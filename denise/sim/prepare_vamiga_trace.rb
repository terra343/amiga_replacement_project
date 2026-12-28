#!/usr/bin/env ruby

input_path, output_path = ARGV
abort "usage: prepare_vamiga_trace.rb input.tsv output.tsv" unless output_path

rows = []
target_frame = nil
start_cycle = nil
frame_starts = {}

File.foreach(input_path) do |line|
  fields = line.chomp.split("\t")
  next if fields[0] == "kind"

  kind, cycle, frame, vpos, hpos, rga, data = fields
  cycle = cycle.to_i
  frame = frame.to_i
  vpos = vpos.to_i
  hpos = hpos.to_i

  frame_starts[frame] ||= cycle if kind == "L" && vpos == 0
  if !target_frame && %w[R C].include?(kind) && vpos == 50 && rga == "80" && data == "1201"
    target_frame = frame
    start_cycle = frame_starts[target_frame]
    break
  end
end

abort "could not locate a stable test frame start" unless target_frame && start_cycle

File.foreach(input_path) do |line|
  fields = line.chomp.split("\t")
  next if fields[0] == "kind"

  kind, cycle, frame, vpos, hpos, rga, data = fields
  cycle = cycle.to_i
  frame = frame.to_i
  vpos = vpos.to_i
  hpos = hpos.to_i

  if kind == "L" && frame == target_frame && vpos == 0
    next
  end

  break if kind == "L" && frame == target_frame + 1 && vpos == 0
  next unless start_cycle

  # Captured rows are vpos 28..312. Register writes above them are kept: that is where the
  # copper list's frame-top setup lands (BPLCON1-3, DIWSTRT/STOP, colours) and where sprite
  # DMA fetches the POS/CTL of sprites that start near the top. Dropping them replays the
  # frame with power-up register values.
  next unless frame == target_frame && vpos <= 312
  next if kind == "L" && vpos < 28

  tick = 2 * (cycle - start_cycle)

  if kind == "L"
    row = vpos - 28 if vpos >= 28 && vpos <= 312
    if row
      # STRHOR ($03C, RGA $1E), as Agnus sends on display lines. $1C is STREQU, which
      # marks a vertical-blank line.
      rows << [tick - 17, 1, "A", 0x1E, 0, -1]
      rows << [tick - 2, 2, "D", 0x1E, 0, -1]
      rows << [tick, 0, "L", 0, 0, row]
    end
  else
    address = rga.to_i(16)
    value = data.to_i(16)
    rows << [tick - 17, 1, "A", address, value, -1]
    rows << [tick - 2, 2, "D", address, value, -1]
  end
end

abort "could not find a complete spralign frame in trace" unless start_cycle

rows.sort_by! { |tick, priority, *| [tick, priority] }
File.open(output_path, "w") do |output|
  rows.each do |tick, _priority, operation, address, value, row|
    next if tick < 0
    output.printf("%d %s %02X %04X %d\n", tick, operation, address, value, row)
  end
end

puts "frame=#{target_frame} start_cycle=#{start_cycle} events=#{rows.length} output=#{output_path}"