// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The FPGA design and the transistors of the 8520R4 side by side, on the same pins, with random
// software and random things outside. All pins are compared at the end of each half of E, the data
// bus at the end of a read.
//
//   lockstep <netlist> <seed> <cycles> [first cycle to print]       COV=1 shows what was covered

#include <map>
#include "../sim/fpga.h"
#include "Vcia___024root.h"
#include "chip.h"

static const char *NAME[] = {"PRA", "PRB", "DDRA", "DDRB", "TALO", "TAHI", "TBLO", "TBHI",
                             "TODLO", "TODMID", "TODHI", "NONE", "SDR", "ICR", "CRA", "CRB"};

// ---- random numbers
static uint32_t state;
static uint32_t rnd() { state ^= state << 13; state ^= state >> 17; state ^= state << 5; return state; }
static int      upto(int n) { return (rnd() >> 3) % n; }
static bool     chance(int per_1000) { return upto(1000) < per_1000; }
template <size_t N> static int one_of(const int (&list)[N]) { return list[upto(N)]; }

// ---- What the software and the rest of the world do for a while
struct Mood {
  int access, cnt, flag, tod, ports;               // how often, per 1000 cycles
  int weight[16];                                  // of each register
  int left;

  void next() {
    access = one_of({5, 20, 60, 150, 400, 800});
    cnt    = one_of({0, 0, 50, 200, 500});
    flag   = one_of({0, 0, 12, 50, 125});
    tod    = upto(3) ? 0 : upto(2) ? 400 : 60;
    ports  = upto(200);
    for (int &w : weight) w = upto(3) ? 0 : 1 + upto(6);
    if (chance(500)) { weight[SDR] += 4; weight[CRA]++; weight[ICR]++; }
    if (chance(400)) { weight[TODLO] += 3; weight[TODMID] += 2; weight[TODHI] += 2; weight[CRB]++; tod = 400; }
    weight[ICR]++;
    weight[1 + upto(15)] += 3;
    left = 50 + upto(600);
  }

  int reg() {
    int total = 0, r = 0;
    for (int w : weight) total += w;
    for (total = upto(total); (total -= weight[r]) >= 0; r++);
    return r;
  }
};

// Values that make something happen soon
static uint8_t value(int reg) {
  int edge = one_of({0x00, 0xFF, 0xFE, 0x0F, 0xF0, 0x01, 0xFD, 0xEF});
  switch (reg) {
    case TALO: case TBLO:                return chance(700) ? upto(14) : chance(300) ? edge : rnd();
    case TAHI: case TBHI:                return chance(850) ? 0 : upto(3);
    case TODLO: case TODMID: case TODHI: return chance(850) ? edge : rnd();
    case CRA:                            return chance(700) ? (rnd() | 1) & ~(upto(3) ? 0x20 : 0) : rnd();
    case CRB:                            return chance(700) ? rnd() | 1 : rnd();
    default:                             return rnd();
  }
}

int main(int argc, char **argv) {
  if (argc < 4) { fprintf(stderr, "lockstep <netlist> <seed> <cycles> [first cycle to print]\n"); return 2; }
  state       = atoi(argv[2]) * 2654435761u + 12345;
  long cycles = atol(argv[3]), print = argc > 4 ? atol(argv[4]) : 1L << 40;

  static Chip chip(argv[1]);
  static Fpga fpga;
  Pins pins;
  Mood mood;
  mood.next();

  map<string, long> covered;
  long differences = 0, resets = 0, sdr_written = -9, cycle;
  int  reset = 0;
  bool aligned = false;

  const int WARM_UP = 120;                         // a reset, and 60 cycles for everything to settle
  for (cycle = -WARM_UP; cycle < cycles; cycle++) {
    bool warm = cycle < 0, reset_n = cycle >= -60;

    // No edges on CNT, FLAG and TOD during a reset, and no byte on its way to the shift register
    // when it starts: two things at the same moment, and the chip itself can go either way.
    if (!warm && !reset && cycle > sdr_written + 4 && chance(1)) { reset = 22 + upto(6); resets++; }
    if (reset) reset_n = reset-- <= 10 ? false : true;
    if (!mood.left--) mood.next();

    bool    access = !warm && reset_n && pins.reset_n && chance(mood.access);
    int     reg    = access ? mood.reg() : upto(16);
    bool    write  = access && chance(reg == ICR ? 250 : 550);
    uint8_t data   = write ? value(reg) : 0;
    if (write && reg == SDR) sdr_written = cycle;

    // The slots in which the other pins move, -1 for not at all. CNT waits until its output has
    // changed: the chip also takes spikes that the filter in the FPGA is there to remove.
    int cnt   = chance(mood.cnt) ? (upto(2) ? 6 + upto(6) : 19 + upto(3)) : -1;
    int flag  = chance(mood.flag) ? 3 + upto(8) : -1;
    int tod   = chance(mood.tod) ? 3 + upto(8) : -1;
    int ports = chance(mood.ports) ? 3 + upto(18) : -1;
    if (ports == 16) ports = 17;                   // not when E rises
    if (reset) cnt = flag = tod = -1;
    if (warm) { flag = tod = -1; cnt = cycle >= -50 && cycle < -10 ? 5 : -1; }

    for (int slot = 0; slot < 32; slot++) {
      if (slot == 0)  pins.e = 0;
      if (slot == 2)  pins.drive_data = 0;
      if (slot == 4)  { pins.cs = access; pins.rs = reg; pins.read = !write; }
      if (slot == 5)  pins.reset_n = reset_n;
      if (slot == 12) { pins.drive_data = write; pins.data = data; }
      if (slot == 16) pins.e = 1;
      if (slot == cnt) { pins.cnt = !pins.cnt; if (chance(600)) pins.sp = upto(2); }
      if (slot == flag) pins.flag = !pins.flag;
      if (slot == tod)  pins.tod = !pins.tod;
      if (slot == ports) { pins.pa = upto(3) ? 0xFF : rnd(); pins.pb = upto(3) ? 0xFF : rnd(); }

      fpga.slot(pins);
      Pins lets_go = pins;                         // nobody outside fights an output
      lets_go.pa |= fpga.v.pa_oe;
      lets_go.pb |= fpga.v.pb_oe;
      chip.slot(lets_go);

      if (warm || slot % 16 != 15) continue;
      Levels c = chip.levels(), f = fpga.levels();
      auto compare = [&](const char *pin, int chip_has, int fpga_has) {
        if (chip_has != fpga_has && differences++ < 8)
          printf("cycle %ld %s  %-4s chip %02x  fpga %02x   (%s %s %02x)\n", cycle, slot == 15 ? "low " : "high", pin,
                 chip_has, fpga_has, !access ? "-" : write ? "write" : "read", NAME[reg], data);
      };
      compare("PA", c.pa, f.pa);
      compare("PB", c.pb, f.pb);
      compare("IRQ", c.irq_n, f.irq_n);
      compare("PC", c.pc_n, f.pc_n);
      compare("CNT", c.cnt, f.cnt);
      compare("SP", c.sp, f.sp);
      if (slot == 31 && access && !write) compare("DB", c.data, f.data);
      if (slot == 31) {
        if (access) covered[string(write ? "write " : "read  ") + NAME[reg]]++;
        covered["irq"] += !f.irq_n; covered["pc"] += !f.pc_n; covered["cnt low"] += !f.cnt; covered["sp low"] += !f.sp;
        if (cycle >= print)
          printf("%6ld  %-5s %-6s %02x   PA %02x PB %02x irq %d pc %d cnt %d sp %d   chip PA %02x PB %02x irq %d pc %d cnt %d sp %d\n",
                 cycle, !access ? "-" : write ? "write" : "read", NAME[reg], write ? data : f.data,
                 f.pa, f.pb, f.irq_n, f.pc_n, f.cnt, f.sp, c.pa, c.pb, c.irq_n, c.pc_n, c.cnt, c.sp);
      }
    }

    // Nothing resets the divide-by-4 in front of TOD. Start the FPGA's where the chip's happens to be.
    if (warm && cycle < -1 && chip.tod_turn()) { fpga.v.rootp->cia__DOT__tod_counter__DOT__divider = 3; aligned = true; }
    if (differences && cycle >= print + 40) break;
    if (differences && argc <= 4) break;
  }

  printf("seed %s: %ld cycles, %ld resets, %ld differences%s\n", argv[2], cycle, resets, differences, aligned ? "" : ", TOD NOT ALIGNED");
  if (getenv("COV")) for (auto &c : covered) printf("   %-14s %ld\n", c.first.c_str(), c.second);
  return differences || !aligned;
}
