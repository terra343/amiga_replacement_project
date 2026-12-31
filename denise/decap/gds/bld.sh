cd "$(dirname "$0")/v"; b=$1; shift; mkdir -p ../$b
verilator --binary --timing -Wno-fatal "$@" --top-module replay_tb --Mdir ../$b/vobj -f src/denise.f sim/replay_tb.sv > ../$b/log 2>&1; tail -1 ../$b/log
