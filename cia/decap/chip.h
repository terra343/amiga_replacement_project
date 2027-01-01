// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The transistors of the 8520R4 as a device. Needs the netlist, see README.md.

#pragma once
#include <array>
#include "../sim/device.h"
#include "nsim.h"

struct Chip : Device {
  Sim sim;
  int data[8], pa[8], pb[8], rs[4], e, cs_n, read, reset_n, flag, tod, cnt, sp, irq_n, pc_n;
  int ph2;                                         // its divide-by-4 for TOD, high once in 4 cycles

  explicit Chip(const char *netlist) {
    sim.load(netlist, number(netlist, "VCC"), number(netlist, "VSS"));
    for (int i = 0; i < 8; i++) {
      string n = to_string(i);
      data[i] = net("DB" + n);
      pa[i]   = net("PA" + n + "PAD");
      pb[i]   = net("PB" + n + "PAD");
      if (i < 4) rs[i] = net("RS" + n + "PAD");
    }
    e       = net("PH2PAD");
    cs_n    = net("CSB");
    read    = net("R.W");
    reset_n = net("RESB");
    flag    = net("FLAGB");
    tod     = net("TODPAD");
    cnt     = net("CNTBP");
    sp      = net("SPPAD");
    irq_n   = net("IRQBPAD");
    pc_n    = net("PCPAD");
    ph2     = net("PH2S");
    for (int i : {irq_n, pc_n}) sim.pu[i] += 0.3;  // the resistors on the board
    for (int i : data)          sim.pu[i] += 0.3;
  }

  void slot(const Pins &in) override {
    sim.pin(e, in.e);
    sim.pin(cs_n, !in.cs);
    sim.pin(read, in.read);
    sim.pin(reset_n, in.reset_n);
    sim.pin(flag, in.flag);
    sim.pin(tod, in.tod);
    for (int i = 0; i < 4; i++) sim.pin(rs[i], in.rs >> i & 1);
    for (int i = 0; i < 8; i++) {
      if (in.drive_data) sim.pin(data[i], in.data >> i & 1);
      else               sim.release(data[i]);
      pull(pa[i], in.pa >> i & 1);
      pull(pb[i], in.pb >> i & 1);
    }
    pull(cnt, in.cnt);
    pull(sp, in.sp);
    sim.settle();
  }

  Levels levels() override {
    return {byte(data), byte(pa), byte(pb), bool(sim.st[irq_n]), bool(sim.st[pc_n]), bool(sim.st[cnt]), bool(sim.st[sp])};
  }

  // In the first of the four cycles between two turns of the TOD counter
  bool tod_turn() { return sim.st[ph2]; }

private:
  // A pin that can also be an output: low from outside, or left alone. The simulator would let an
  // outside 1 win over the chip.
  void pull(int net, bool high) { if (high) sim.release(net); else sim.pin(net, 0); }

  uint8_t byte(const int *nets) { int b = 0; for (int i = 0; i < 8; i++) b |= sim.st[nets[i]] << i; return b; }

  static bool named(const string &names, const string &name) { return ("|" + names + "|").find("|" + name + "|") != string::npos; }

  int net(const string &name) {
    for (int i = 0; i < sim.n; i++) if (named(sim.name[i], name)) return i;
    fprintf(stderr, "no net %s\n", name.c_str());
    exit(1);
  }

  // The supplies have to be known before the netlist can be loaded
  static int number(const char *file, const string &name) {
    FILE *f = fopen(file, "r");
    if (!f) { perror(file); exit(1); }
    static char line[65536], names[60000];
    int n, found = 0;
    while (fgets(line, sizeof line, f))
      if (sscanf(line, "N %d %*s %*s %59999s", &n, names) == 2 && named(names, name)) found = n;
    fclose(f);
    return found;
  }
};
