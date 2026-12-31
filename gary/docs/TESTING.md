# How it is tested

```
layout of the 5719R4  ->  transistors  ->  sim/gary_model.sv  ->  the FPGA design
          extract.py, netlist.py   check_model.sh         make test
```

## The model against the transistors
[`sim/gary_model.sv`](../sim/gary_model.sv) is the chip as readable gates, with its loops and latches. `make chip-test` compares it with the netlist from the layout: one pin changes at a time, both settle, all 17 outputs must agree. Four runs with different seeds.

Result: 6 million steps, no differences. 15 errors put into the model on purpose were all found. This needs the netlist, which is not in the repository, see [decap](../decap/README.md).

## The FPGA against the model
`make test` puts [`top.sv`](../src/top.sv) and the model on the same bus ([`bus_tb.sv`](../sim/bus_tb.sv)), with pad delays, jitter on the clock, and another phase of the fast clock in each run:

- a 68000 in step with the clocks, its delays anywhere within the data sheet
- a master with strobes at any time, half of its cycles as DMA
- Agnus taking cycles, cards that pull XRDY or `/OVR`, both settings of OVL and `/EXRAM`, resets, the floppy lines

Three things are checked:

1. `/DTACK` is the same at every point where the 68000 looks at it.
2. No output differs for longer than 45 ns.
3. No output has a pulse that the chip does not have.

Result: no errors in 24 000 cycles, nor in the 120 000 of `make soak`. The netlist after synthesis passed the same test. Of 12 errors put into the FPGA code on purpose, 11 were found. The twelfth lasts one 9 ns clock and only matters when RW falls within a few ns of `/AS` rising.

## What this does not cover
- Changes closer together than about 10 ns, or that close to a clock edge. The chip itself can go either way there.
- Real hardware: voltage levels, slow edges, the load on the open drain lines.
