// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// A Paula as the tests see it: something with the 8364's pins. There are two,
// the FPGA design (fpga.h) and the transistors of the chip (../decap/chip.h).

#pragma once
#include <cstdint>

// What the outside does to the pins. Levels as on the socket.
struct Pins {
  uint8_t  rga = 0xFF;                             // bits 8 to 1
  uint16_t data = 0xFFFF;
  bool     drive_data = 0;
  bool     res_n = 1;
  bool     int2_n = 1, int3_n = 1, int6_n = 1;
  uint8_t  pot = 15, pot_drive = 0;                // 0X 0Y 1X 1Y, and which of them are driven
  bool     rxd = 1, dkrd_n = 1;
};

// What is on the pins then
struct Levels {
  uint16_t data;
  bool     drives;                                 // the chip has the bus
  uint8_t  ipl_n;
  bool     dmal, txd, dkwd_n, dkwe;
  uint8_t  pot;
  int      sound[4];                               // -128 to 127
};

// A CCK is 16 slots: CCK is high in 0 to 7 and CCKQ in 4 to 11
struct Device {
  virtual ~Device() {}
  virtual void   slot(int n, const Pins &pins) = 0;
  virtual Levels levels() = 0;
};

enum Reg {
  DSKDATR = 0x08, ADKCONR = 0x10, POT0DAT = 0x12, POT1DAT = 0x14, POTGOR = 0x16, SERDATR = 0x18, DSKBYTR = 0x1A,
  INTENAR = 0x1C, INTREQR = 0x1E, DSKLEN = 0x24, DSKDAT = 0x26, SERDAT = 0x30, SERPER = 0x32, POTGO = 0x34,
  STREQU = 0x38, STRVBL = 0x3A, STRHOR = 0x3C, DSKSYNC = 0x7E, DMACON = 0x96, INTENA = 0x9A, INTREQ = 0x9C, ADKCON = 0x9E,
  AUD0LEN = 0xA4, AUD0PER = 0xA6, AUD0VOL = 0xA8, AUD0DAT = 0xAA, NOTHING = 0x1FE
};
