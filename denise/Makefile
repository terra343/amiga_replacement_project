# Super Denise for the iCE40HX8K. Needs yosys, nextpnr-ice40, icestorm and, for the tests, verilator.
#
#   make            build/denise.bin
#   make test       lint, stress test against stored signatures, demo picture (under a minute)
#   make netlist-test  compare with the transistor netlist (needs its stored logs, see docs/TESTING.md)
#   make prog       write denise.bin to the flash of the board on the FT4232H
#   make hires-ham  a demo: simulated pictures and a floppy for a real Amiga
#   make release    copy build/denise.bin to denise.bin, the one kept in git

CORE    := $(shell cat src/denise.f)
FPGA    := $(CORE) src/pll.sv src/cck_sync.sv src/top.sv
PINMAP  := constraints/denise.pcf
DEVICE  := hx8k
PACKAGE := cb132
MHZ     := 57

B         := build
VERILATOR := verilator --binary --timing -O3 -Wno-fatal

all: $(B)/denise.bin

$(B):
	mkdir -p $@

# ---- FPGA
$(B)/denise.json: $(FPGA) | $(B)
	yosys -q -l $(B)/yosys.log -p "read_verilog -sv $(FPGA); synth_ice40 -top top -json $@"

$(B)/denise.asc: $(B)/denise.json $(PINMAP)
	nextpnr-ice40 -q -l $(B)/nextpnr.log --freq $(MHZ) --$(DEVICE) --package $(PACKAGE) --pcf $(PINMAP) --json $< --asc $@
	@grep -E "ICESTORM_(LC|RAM):" $(B)/nextpnr.log | head -2; grep "Max frequency" $(B)/nextpnr.log | tail -1

$(B)/denise.bin: $(B)/denise.asc
	icepack $< $@

release: $(B)/denise.bin
	cp $< denise.bin

prog: denise.bin
	iceprog -d i:0x0403:0x6011 $<

# ---- tests
test: lint stress demo

lint: | $(B)
	verilator --lint-only -Wall -Wno-PROCASSINIT -Wno-UNUSEDSIGNAL -f src/denise.f --top-module denise

$(B)/%/run: sim/%.sv $(CORE) | $(B)
	$(VERILATOR) --top-module $* --Mdir $(@D) -o run -f src/denise.f $< > $(B)/$*.log 2>&1 || { cat $(B)/$*.log; exit 1; }

stress: $(B)/stress_tb/run
	$< | grep '^lines' > $(B)/stress.txt
	diff sim/stress.golden $(B)/stress.txt && echo "stress test: no differences"

golden: $(B)/stress_tb/run
	$< | grep '^lines' > sim/stress.golden

demo: $(B)/demo_tb/run
	$< +out=$(B)/demo.ppm | grep wrote

netlist-test:
	python3 -I decap/sim/replay.py regress
	python3 -I decap/sim/replay.py pins

# replay a trace made by vAmiga and sim/prepare_vamiga_trace.rb: make replay TRACE=file.tsv
TRACE ?= test-output/spralign_plus_replay.tsv
replay: $(B)/replay_tb/run
	$< +trace=$(TRACE) +height=285 +out=$(B)/replay.ppm

# ---- true colour from half of a HAM mode, see demos/hires_ham. Python needs numpy and Pillow.
PYTHON ?= python3
HAM    := $(B)/hires_ham
hires-ham: $(B)/replay_tb/run
	@mkdir -p $(HAM)
	for m in green rotate; do $(PYTHON) demos/hires_ham/make.py $$m $(HAM)/$$m $(PICTURE) && \
	  $< +trace=$(HAM)/$$m.trace +height=262 +out=$(HAM)/$$m.ppm > /dev/null || exit 1; done
	$(PYTHON) demos/hires_ham/check.py $(HAM)/green $(HAM)/rotate
	$(PYTHON) demos/hires_ham/make_disk.py $(HAM)/green.data $(HAM)/rotate.data $(HAM)/hires_ham.adf

clean:
	rm -rf $(B)

.PHONY: all release prog test lint stress golden demo netlist-test replay hires-ham clean
.SECONDARY:
