PROJ    = denise
FILES   = $(wildcard src/*.v) $(wildcard src/*.sv)
PINMAP  = constraints/denise.pcf
DEVICE  = hx8k
PACKAGE = cb132
VAMIGA ?= /tmp/vamiga-derived/Build/Products/Release/Headless
VAMIGA_TS ?= $(HOME)/Dev/vAmigaTS/Denise/Sprites/align/spralign
VAMIGA_TRACE ?= /tmp/spralign_plus_denise.tsv

all: $(PROJ).bin

stats: $(FILES)
	yosys -p "tee -q hierarchy -top top; tee -q proc; tee -q opt; stat" $(FILES)

sim-render:
	verilator --binary --timing -Wno-fatal --top-module spralign_smoke_tb --Mdir test-output/obj_dir src/denise.v src/quad.v src/ecs8373.v sim/spralign_smoke_tb.v
	test-output/obj_dir/Vspralign_smoke_tb
	sips -s format tiff test-output/rtl_spralign_smoke.ppm --out test-output/rtl_spralign_smoke.tiff

sim-replay:
	verilator --binary --timing -Wno-fatal --top-module spralign_trace_tb --Mdir test-output/trace_obj_dir src/denise.v src/quad.v src/ecs8373.v sim/spralign_trace_tb.v
	test-output/trace_obj_dir/Vspralign_trace_tb +trace=test-output/spralign_plus_replay.tsv
	sips -s format tiff test-output/rtl_spralign_plus_trace.ppm --out test-output/rtl_spralign_plus_trace.tiff

trace-replay:
	cp $(VAMIGA_TS)/spralign.adf /tmp/Sprites_align_spralign_plus.adf
	cd $(VAMIGA_TS) && VAMIGA_DENISE_TRACE=$(VAMIGA_TRACE) $(VAMIGA) spralign_plus.retrosh
	ruby sim/prepare_vamiga_trace.rb $(VAMIGA_TRACE) test-output/spralign_plus_replay.tsv
	$(MAKE) sim-replay

%.json: $(FILES)
	yosys -q -p "synth_ice40 -json $@ -top top" $(FILES)

%.asc: %.json $(PINMAP)
	nextpnr-ice40  --freq 57 --$(DEVICE) --package $(PACKAGE) --pcf $(PINMAP) --json $< --asc $@

%.bin: %.asc
	icepack $< $@

prog: $(PROJ).bin
	iceprog -d i:0x0403:0x6011 $<

clean:
	rm -f *.json *.asc *.bin

.PHONY: all prog clean stats sim-render sim-replay trace-replay
