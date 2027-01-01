// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The transistors of the 8364R7 as a device. Needs the netlist, see README.md.

#pragma once
#include <array>
#include "../sim/device.h"
#include "nsim.h"

struct Chip : Device {
  Sim sim;
  int cck, cckq, rga[8], data[16], res, int2, int3, int6, ipl[3], dmal, rxd, txd, dkrd, dkwd, dkwe, pot[4];

  explicit Chip(const char *netlist) {
    sim.load(netlist, number(netlist, "VDD"), number(netlist, "VSS"));
    for (int i = 0; i < 16; i++) data[i] = net("D" + to_string(i));
    for (int i = 0; i < 8; i++)  rga[i]  = net("RGA" + to_string(i + 1));
    for (int i = 0; i < 3; i++)  ipl[i]  = net("IPL" + to_string(i) + "B");
    const char *pots[] = {"POT0X", "POT0Y", "POT1X", "POT1Y"};
    for (int i = 0; i < 4; i++) { pot[i] = net(pots[i]); sim.pu[pot[i]] += 0.02; }
    cck  = net("CCK");    cckq = net("CCKQ");  res  = net("RESB");
    int2 = net("INT2B");  int3 = net("INT3B"); int6 = net("INT6B");
    rxd  = net("RXD");    txd  = net("TXD");   dmal = net("DMAL");
    dkrd = net("DKRDB");  dkwd = net("DKWDB"); dkwe = net("DKWE");
    for (int i : ipl)  sim.pu[i] += 0.3;           // the resistors on the board
    for (int i : data) sim.pu[i] += 0.3;
    find_legs(net("AUDA"), 3, 0);
    find_legs(net("AUDB"), 2, 1);
  }

  void slot(int n, const Pins &in) override {
    sim.pin(cck, n < 8);
    sim.pin(cckq, n >= 4 && n < 12);
    for (int i = 0; i < 8; i++) sim.pin(rga[i], in.rga >> i & 1);
    for (int i = 0; i < 16; i++) {
      if (in.drive_data) sim.pin(data[i], in.data >> i & 1);
      else               sim.release(data[i]);
    }
    sim.pin(res, in.res_n);
    sim.pin(int2, in.int2_n);
    sim.pin(int3, in.int3_n);
    sim.pin(int6, in.int6_n);
    sim.pin(rxd, in.rxd);
    sim.pin(dkrd, in.dkrd_n);
    for (int i : pot) sim.release(i);
    sim.settle();
    // whatever is on a pot pin is weaker than an output
    for (int i = 0; i < 4; i++) if ((in.pot_drive >> i & 1) && !driven(pot[i])) sim.pin(pot[i], in.pot >> i & 1);
    sim.settle();
  }

  Levels levels() override {
    Levels l{uint16_t(bits(data, 16)), false, uint8_t(bits(ipl, 3)), bool(sim.st[dmal]), bool(sim.st[txd]),
             bool(sim.st[dkwd]), bool(sim.st[dkwe]), uint8_t(bits(pot, 4))};
    for (int i : data) l.drives |= driven(i);
    for (int c = 0; c < 4; c++) {
      l.sound[c] = 0;
      for (auto &leg : legs[c]) if (sim.on[leg.t]) l.sound[c] += leg.weight;
    }
    return l;
  }

  int state(int id) { return sim.st[sim.ix[id]]; }

private:
  // one of the big transistors is on
  bool driven(int pin) {
    for (auto &c : sim.chan[pin]) if (sim.on[c.t] && (c.o == sim.vcc || c.o == sim.gnd)) return true;
    return false;
  }

  // The converters: a switch per bit, and behind it the transistor that sets the current (README.md).
  // The switches are as wide as their bit is worth. Only that number is used here.
  struct Leg { int t, weight; };
  vector<Leg> legs[4];

  void find_legs(int pin, int first, int second) {
    vector<Leg> all;
    for (auto &c : sim.chan[pin]) {
      int w = lround(sim.tr[c.t].s * 4 / 30), weight = w < 12 ? w : w < 24 ? 16 : 32;
      if (w) all.push_back({c.t, sim.pu[c.o] > 0 ? weight : -weight});
    }
    // found from one end of the pin to the other: half of them belong to each channel
    for (size_t i = 0; i < all.size(); i++) legs[i < all.size() / 2 ? first : second].push_back(all[i]);
  }

  int bits(const int *nets, int n) { int b = 0; for (int i = 0; i < n; i++) b |= sim.st[nets[i]] << i; return b; }

  int net(const string &name) {
    for (int i = 0; i < sim.n; i++) if (sim.name[i] == name) return i;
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
      if (sscanf(line, "N %d %*s %*s %59999s", &n, names) == 2 && !found && name == names) found = n;
    fclose(f);
    return found;
  }
};
