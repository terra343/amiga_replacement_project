// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The FPGA design as a device. One clock per slot.

#pragma once
#include "device.h"
#include "Vpaula.h"

struct Fpga : Device {
  Vpaula v;
  Pins   in;
  int    n = 0;

  void slot(int slot, const Pins &pins) override {
    // the clock that starts this slot has seen the inputs of the last one
    v.clk = 1; v.eval();
    n          = slot;
    in         = pins;
    v.step     = slot;
    v.rga      = pins.rga;
    v.db_in    = pins.drive_data ? pins.data : v.db_drive ? v.db_out : 0xFFFF;
    v.reset_in = !pins.res_n;
    v.int2     = !pins.int2_n;
    v.int3     = !pins.int3_n;
    v.int6     = !pins.int6_n;
    v.rxd      = pins.rxd;
    v.disk_read_n = pins.dkrd_n;
    v.pot      = pot();
    v.clk = 0; v.eval();
  }

  uint8_t pot() { return (((in.pot & in.pot_drive) | ~in.pot_drive | v.pot_high) & ~v.pot_low) & 15; }

  Levels levels() override {
    Levels l{uint16_t(v.db_drive ? v.db_out : in.drive_data ? in.data : 0xFFFF), bool(v.db_drive), uint8_t(7 & ~v.level),
             bool(v.dmal), bool(v.txd), !v.disk_write, bool(v.disk_write_enable), pot()};
    for (int c = 0; c < 4; c++) l.sound[c] = int8_t(v.sample >> 8 * c);
    return l;
  }
};
