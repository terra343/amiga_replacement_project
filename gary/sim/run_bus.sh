#!/bin/sh
# One run of bus_tb: run_bus.sh <seed> <cycles> <result file>. The result file only appears if it passes.
log="$3.log"
if vvp -n build/bus_tb.vvp +mode=$(($1 % 2)) +pll=$(($1 * 11 % 88)) +seed="$1" +cycles="$2" +table > "$log"; then
  mv "$log" "$3"
else
  cat "$log"
  exit 1
fi
