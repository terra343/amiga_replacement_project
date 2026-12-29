cd "$(dirname "$0")/v"; b=$1; shift; mkdir -p ../$b
verilator --binary --timing -Wno-fatal "$@" --top-module replay_tb --Mdir ../$b/vobj src/denise.v src/quad.v src/ecs8373.v sim/replay_tb.v > ../$b/log 2>&1; tail -1 ../$b/log
