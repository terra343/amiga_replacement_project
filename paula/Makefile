# Paula for the iCE40HX8K. Needs yosys, nextpnr-ice40, icestorm and, for the tests, verilator
# and iverilog.
#
#   make            build/paula.bin
#   make test       lint, what the registers do, and the pins on the chip bus
#   make test-syn   the same for the design after synthesis
#   make prog       write build/paula.bin to the flash of the board on the FT4232H
#
# Against the transistors of the chip, only with decap/paula.txt, see decap/README.md:
#   make chip-test  the same tests, and 8 random runs side by side with the FPGA design
#   make soak       56 longer ones, a few minutes

MAKEFLAGS += -j8

CORE    := $(shell cat src/paula.f)
FPGA    := $(CORE) src/pll.sv src/cck_sync.sv src/dac.sv src/top.sv
PINMAP  := constraints/paula.pcf
NETLIST := decap/paula.txt

# ---- FPGA
all: build/paula.bin

build/paula.json: $(FPGA)
	@mkdir -p build
	yosys -q -l build/yosys.log -p "read_verilog -sv $(FPGA); synth_ice40 -top top -json $@; write_verilog -noattr build/top_syn.v"

build/paula.asc: build/paula.json $(PINMAP)
	nextpnr-ice40 -q -l build/nextpnr.log --freq 57 --hx8k --package cb132 --pcf $(PINMAP) --json $< --asc $@
	@grep -E "ICESTORM_LC:" build/nextpnr.log | head -1; grep -E "Max (freq|delay)" build/nextpnr.log | tail -5

build/paula.bin: build/paula.asc
	icepack $< $@

prog: build/paula.bin
	iceprog -d i:0x0403:0x6011 $<

# ---- tests
LINT := -Wno-PROCASSINIT -Wno-UNUSEDSIGNAL
SIM   = verilator --cc --exe --build -j 4 -O3 -Wno-fatal --top-module paula -CFLAGS "-std=c++17 -O3 -w $(2)" \
        --Mdir build/$(1) -o $(1)
# The pins with the clock in five places against CCK, 17.6 ns is once around
PHASES = for p in 0 44 88 132 170; do vvp -n $(1) +pll=$$p > $(1).$$p & done; wait; \
         cat $(1).[0-9]* | grep -v finish; test `cat $(1).[0-9]* | grep -c ", 0 errors"` = 5
CELLS = $(shell yosys-config --datdir)/ice40/cells_sim.v

test: lint build/tests/tests build/top_tb.vvp
	build/tests/tests
	$(call PHASES,build/top_tb.vvp)

lint:
	verilator --lint-only -Wall $(LINT) -f src/paula.f --top-module paula

build/tests/tests: $(CORE) sim/tests.cpp sim/device.h sim/fpga.h
	@mkdir -p build
	$(call SIM,tests) $(LINT) $(CORE) $(CURDIR)/sim/tests.cpp > build/tests.log

build/top_tb.vvp: $(FPGA) sim/top_tb.sv
	@mkdir -p build
	iverilog -g2012 -o $@ $^ 2>&1 | grep -v "^[^ ]* sorry: constant selects" || true

# ---- the same after synthesis
test-syn: build/tests_syn/tests_syn build/top_syn.vvp
	build/tests_syn/tests_syn
	$(call PHASES,build/top_syn.vvp)

build/core_syn.v: $(CORE)
	@mkdir -p build
	yosys -q -p "read_verilog -sv $(CORE); synth_ice40 -flatten -top paula; write_verilog -noattr $@"

build/tests_syn/tests_syn: build/core_syn.v sim/tests.cpp sim/device.h sim/fpga.h
	$(call SIM,tests_syn) -Wno-lint -DNO_ICE40_DEFAULT_ASSIGNMENTS $< $(CELLS) $(CURDIR)/sim/tests.cpp > build/tests_syn.log

build/top_syn.vvp: build/paula.json sim/top_tb.sv
	sed 's/SB_PLL40_CORE/PLL_MODEL/' build/top_syn.v > build/top_syn_pll.v
	iverilog -g2012 -DNO_ICE40_DEFAULT_ASSIGNMENTS -DNETLIST -o $@ build/top_syn_pll.v $(CELLS) sim/top_tb.sv

# ---- against the chip. "No settle" at power-up is an oscillator without a clock yet.
SHORT := $(foreach n,1 2 3 4 5 6 7 8,build/run/$(n).50000)
LONG  := $(shell seq -f "build/run/%.0f.80000" 101 156)

chip-test: build/chip_tests/chip_tests $(SHORT)
	build/chip_tests/chip_tests $(NETLIST) 2> build/chip_tests.log
	@cat $(SHORT)

soak: $(LONG)
	@cat $(LONG) | grep '^seed' | grep -c ' 0 differences'

build/chip_tests/chip_tests: $(CORE) sim/tests.cpp sim/device.h sim/fpga.h decap/chip.h decap/nsim.h
	@mkdir -p build
	$(call SIM,chip_tests,-DCHIP) $(LINT) $(CORE) $(CURDIR)/sim/tests.cpp > build/chip_tests_build.log

build/lockstep/lockstep: $(CORE) decap/lockstep.cpp sim/device.h sim/fpga.h decap/chip.h decap/nsim.h
	@mkdir -p build
	$(call SIM,lockstep) --public-flat-rw $(LINT) $(CORE) $(CURDIR)/decap/lockstep.cpp > build/lockstep.log

# build/run/<seed>.<cycles>. The result only appears if the run passes.
build/run/%: build/lockstep/lockstep
	@mkdir -p build/run
	@$< $(NETLIST) $(basename $*) $(subst .,,$(suffix $*)) > $@.log 2> $@.err && mv $@.log $@ || { cat $@.log; exit 1; }

.PHONY: all prog test test-syn lint chip-test soak
