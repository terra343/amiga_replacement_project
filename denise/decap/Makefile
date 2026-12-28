# Switch-level netlist: Icarus Verilog only (tranif/strengths; not synthesizable).
# Regenerate the Verilog netlist of the 8373R4 dissection (sheet 1) and check it.
# newest save of the dissection (fixes the H0..7 / D0..7 label order); 8373r4_dissect.sch is older
SCH  := ../8373r4_dissection/0/8373r4_0_cheatsheet_first_pass.sch
GEN  := gen/denise8373_sheet1.v gen/blk_9h_gun.v gen/blk_sprite.v gen/blk_joy.v gen/blk_clx.v

all: $(GEN) check

# the dissection is not in the repository (see README.md); without it the gen/ files are used as they are
ifneq ($(wildcard $(SCH)),)
$(GEN) &: $(SCH) $(wildcard tools/*.py)
	python3 -I tools/run_sheet1.py $(SCH) gen/denise8373_sheet1.v
endif

check: $(GEN)
	iverilog -g2005 -o /dev/null lib/primitives.v lib/colour_ram.v $(GEN)

SIMSRC := lib/primitives.v lib/colour_ram.v $(GEN)
sim: $(GEN)
	mkdir -p sim/out
	iverilog -g2005 -I. -o sim/out/chip.vvp $(SIMSRC) sim/tb_chip.v && vvp -n sim/out/chip.vvp
	iverilog -g2005 -o sim/out/bs.vvp lib/primitives.v gen/blk_bplshift.v sim/tb_bplshift.v && vvp -n sim/out/bs.vvp
	iverilog -g2005 -I. -o sim/out/joy.vvp $(SIMSRC) sim/tb_joy.v && vvp -n sim/out/joy.vvp > sim/out/joy.log
	grep -E 'CHK|DONE' sim/out/joy.log && grep -q 'DONE fails=0' sim/out/joy.log
	iverilog -g2005 -I. -o sim/out/line.vvp $(SIMSRC) sim/tb_line.v
	python3 -I sim/check.py

.PHONY: all check sim
