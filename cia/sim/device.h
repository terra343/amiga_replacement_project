// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// A CIA as the tests see it: something with the 8520's pins. There are two,
// the FPGA design (fpga.h) and the transistors of the chip (../decap/chip.h).

#pragma once
#include <cstdint>

// What the outside does to the pins. Levels as on the socket, except cs, which is 1 when selected.
struct Pins {
  bool    e = 0, cs = 0, read = 1;
  uint8_t rs = 0, data = 0;
  bool    drive_data = 0;
  bool    reset_n = 1;
  uint8_t pa = 0xFF, pb = 0xFF;                    // 1 lets go of the pin
  bool    flag = 1, tod = 1, cnt = 1, sp = 1;      // the same for cnt and sp
};

// What is on the pins then
struct Levels {
  uint8_t data, pa, pb;
  bool    irq_n, pc_n, cnt, sp;
};

// One cycle of E is 32 slots: it is low in 0 to 15 and high in 16 to 31
struct Device {
  virtual ~Device() {}
  virtual void   slot(const Pins &pins) = 0;       // the next 1/32 of a cycle, with these inputs
  virtual Levels levels() = 0;
};

enum Reg { PRA, PRB, DDRA, DDRB, TALO, TAHI, TBLO, TBHI, TODLO, TODMID, TODHI, NONE, SDR, ICR, CRA, CRB };
