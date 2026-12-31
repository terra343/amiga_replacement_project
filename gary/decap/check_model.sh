#!/bin/sh
# Compares sim/gary_model.sv with the netlist from the layout: check_model.sh [steps]
# Needs gary_netlist.v, see README.md. Several runs with different seeds, side by side.
cd "$(dirname "$0")" && mkdir -p ../build || exit 1
sed 's/module gary_chip/module gary_layout/' gary_netlist.v > ../build/layout.v
iverilog -g2012 -o ../build/check_model.vvp model_tb.sv ../sim/gary_model.sv ../build/layout.v || exit 1
for s in 1 2 3 4; do vvp -n ../build/check_model.vvp +seed=$s +steps=${1:-300000} & done | cat
wait
