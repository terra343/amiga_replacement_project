# Gary for the iCE40HX8K (Xander board). Needs yosys, nextpnr-ice40, icestorm and, for the tests,
# verilator (lint) and iverilog.
#
#   make            build/gary.bin
#   make test       lint, and the FPGA against the model of the chip, about 20 seconds
#   make soak       the same for longer
#   make chip-test  the model against the netlist from the layout (local only, see decap/README.md)
#   make prog       write build/gary.bin to the flash of the board on the FT4232H

MAKEFLAGS += -j8

CORE   := $(shell cat src/gary.f)
FPGA   := $(CORE) src/pll.sv src/top.sv
PINMAP := constraints/gary.pcf
MHZ    := 115

# ---- FPGA
all: build/gary.bin

build/gary.json: $(FPGA)
	@mkdir -p build
	yosys -q -l build/yosys.log -p "read_verilog -sv $(FPGA); synth_ice40 -top top -json $@"

build/gary.asc: build/gary.json $(PINMAP)
	nextpnr-ice40 -q -l build/nextpnr.log --freq $(MHZ) --hx8k --package cb132 --pcf $(PINMAP) --json $< --asc $@
	@grep -E "ICESTORM_LC:" build/nextpnr.log | head -1; grep -E "Max (freq|delay)" build/nextpnr.log | tail -4

build/gary.bin: build/gary.asc
	icepack $< $@

prog: build/gary.bin
	iceprog -d i:0x0403:0x6011 $<

# ---- tests. Each run has its own phase of the fast clock and its own traffic.
RUNS := $(foreach n,1 2 3 4 5 6 7 8,build/bus/$(n).3000)
LONG := $(foreach n,11 12 13 14 15 16 17 18,build/bus/$(n).15000)

test: lint $(RUNS)
	@cat $(RUNS) | grep '^mode'
	@sed -n '/output/,/RST_n/p' build/bus/2.3000

soak: $(LONG)
	@cat $(LONG) | grep '^mode'

lint:
	verilator --lint-only -Wall -Wno-PROCASSINIT -Wno-UNUSEDSIGNAL -f src/gary.f --top-module gary

build/bus_tb.vvp: $(FPGA) sim/gary_model.sv sim/bus_tb.sv
	@mkdir -p build
	iverilog -g2012 -o $@ $^

# build/bus/<seed>.<cycles>
build/bus/%: build/bus_tb.vvp
	@mkdir -p build/bus
	@sh sim/run_bus.sh $(basename $*) $(subst .,,$(suffix $*)) $@

chip-test:
	decap/check_model.sh

.PHONY: all prog test soak lint chip-test
