// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The FPGA design as a device. Two clocks per slot, 64 in a cycle of E: close to its 50 MHz.

#pragma once
#include "device.h"
#include "Vcia.h"

struct Fpga : Device {
  Vcia v;
  Pins in;

  uint8_t pa() { return (v.pa & v.pa_oe) | (in.pa & ~v.pa_oe); }
  uint8_t pb() { return (v.pb & v.pb_oe) | (in.pb & ~v.pb_oe); }
  bool    cnt() { return in.cnt && !v.cnt_low; }
  bool    sp() { return in.sp && !v.sp_low; }

  void slot(const Pins &pins) override {
    in = pins;
    for (int i = 0; i < 2; i++) {
      // in the order of cia_pkg::pins_t
      uint64_t now = 0;
      auto add = [&](int bits, unsigned value) { now = now << bits | (value & ((1u << bits) - 1)); };
      add(1, in.e);
      add(1, in.cs);
      add(1, in.read);
      add(4, in.rs);
      add(8, in.data);
      add(1, !in.reset_n);
      add(8, pa());
      add(8, pb());
      add(1, !in.flag);
      add(1, in.tod);
      add(1, cnt());
      add(1, sp());
      v.now = now;
      v.clk = 1; v.eval();
      v.clk = 0; v.eval();
    }
  }

  Levels levels() override {
    return {uint8_t(v.data_oe ? v.data : in.drive_data ? in.data : 0xFF), pa(), pb(), !v.irq, !v.pc, cnt(), sp()};
  }
};
