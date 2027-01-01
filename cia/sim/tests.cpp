// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// What the 8520 does, one thing at a time. Each line of a picture is one pin or
// register, each character one cycle of E: # is high, . is low.
//
//   tests              the FPGA design
//   tests <netlist>    the transistors of the chip, if built with -DCHIP
//
// The expected pictures are the same for both: that is how we know they are right.

#include <cstdio>
#include <string>
#include "fpga.h"
#ifdef CHIP
#include "../decap/chip.h"
#endif
using std::string;

static Device *cia;
static Pins    pins;
static Levels  low, high;                          // at the end of each half of the last cycle
static int     failed = 0, passed = 0;
static const char *topic = "";

// ---- the bus, one cycle of E at a time
static uint8_t cycle(bool cs, bool read, int reg, uint8_t data) {
  for (int slot = 0; slot < 32; slot++) {
    if (slot == 0)  pins.e = 0;
    if (slot == 2)  pins.drive_data = 0;
    if (slot == 4)  { pins.cs = cs; pins.read = read; pins.rs = reg; }
    if (slot == 12) { pins.drive_data = cs && !read; pins.data = data; }
    if (slot == 16) pins.e = 1;
    cia->slot(pins);
    if (slot == 15) low = cia->levels();
  }
  high = cia->levels();
  return high.data;
}
static void    write(int reg, uint8_t data) { cycle(1, 0, reg, data); }
static uint8_t read(int reg) { return cycle(1, 1, reg, 0); }
static void    idle(int cycles = 1) { while (cycles-- > 0) cycle(0, 1, 0, 0); }

static void reset() {
  pins = Pins();
  pins.reset_n = 0;
  idle(12);
  pins.reset_n = 1;
  idle(12);
}

// ---- what is expected
static void expect(const char *what, const string &got, const string &wanted) {
  if (got == wanted) { passed++; return; }
  failed++;
  printf("%s, %s\n   got    %s\n   wanted %s\n", topic, what, got.c_str(), wanted.c_str());
}
static string hex(unsigned v, int digits = 2) { char b[16]; snprintf(b, sizeof b, "%0*x", digits, v); return b; }

// A register, read in each of the next cycles
static string reads(int reg, int cycles) {
  string s;
  while (cycles--) s += hex(read(reg)) + (cycles ? " " : "");
  return s;
}
// Pins over the next cycles
struct Picture {
  string irq, pc, cnt, sp, pb6, pb7;
  Picture &add() {
    auto c = [](bool b) { return b ? '#' : '.'; };
    irq += c(high.irq_n); pc += c(high.pc_n); cnt += c(high.cnt); sp += c(high.sp);
    pb6 += c(high.pb >> 6 & 1); pb7 += c(high.pb >> 7 & 1);
    return *this;
  }
  Picture &run(int cycles) { while (cycles--) { idle(); add(); } return *this; }
};
static unsigned tod() { unsigned h = read(TODHI), m = read(TODMID); return h << 16 | m << 8 | read(TODLO); }
static void     tod_pulses(int n) { while (n--) { pins.tod = 0; idle(8); pins.tod = 1; idle(16); } }
static void     set_tod(uint8_t h, uint8_t m, uint8_t l) { write(TODHI, h); write(TODMID, m); write(TODLO, l); }

// ---- the tests
static void after_reset() {
  topic = "after a reset";
  string all;
  for (int r = 0; r < 16; r++) all += hex(read(r)) + (r < 15 ? " " : "");
  expect("registers 0 to 15", all, "ff ff 00 00 ff ff ff ff 00 00 00 ff 00 00 00 00");
}

static void ports() {
  topic = "ports";
  write(PRA, 0x5A);
  write(DDRA, 0x0F);
  idle();
  expect("four bits out", hex(high.pa), "fa");
  pins.pa = 0x3F;
  expect("reading takes the pins, not the register", hex(read(PRA)), "3a");
  expect("DDRA", hex(read(DDRA)), "0f");
  pins.pa = 0xFF;

  write(PRB, 0xFF);
  expect("PC after a write to PRB", Picture().run(8).pc, "##.#####");
  read(PRB);
  expect("PC after a read", Picture().run(8).pc, "##.#####");
  read(PRA); write(DDRB, 0);
  expect("no PC from the others", Picture().run(8).pc, "########");
}

static void timers() {
  topic = "timers";
  reset();
  write(TALO, 3);
  write(TAHI, 0);
  write(CRA, 0x01);
  expect("timer A from 3, continuous", reads(TALO, 16), "03 03 02 01 03 03 02 01 03 03 02 01 03 03 02 01");

  write(CRA, 0x03);
  expect("pulses on PB6, one in latch + 1 cycles", Picture().run(16).pb6, "...#...#...#...#");
  write(CRA, 0x07);
  expect("PB6 toggles", Picture().run(20).pb6, "##....####....####..");

  reset();
  write(TBLO, 4);
  write(CRB, 0x0A);                                // one-shot, pulse on PB7
  write(TBHI, 0);                                  // starts it
  expect("one-shot, started by the high byte", Picture().run(14).pb7, "......#.......");
  expect("and has stopped", hex(read(CRB)), "0a");

  reset();
  write(TALO, 0x34);
  write(TAHI, 0x12);
  write(CRA, 0x01);
  idle(5);
  write(TALO, 0x78);
  write(TAHI, 0x56);
  idle(3);
  expect("a write to a running timer only changes the latch", hex(read(TAHI)), "12");
  write(CRA, 0x11);
  idle(2);
  expect("force load", hex(read(TAHI)), "56");
  expect("the load bit reads 0", hex(read(CRA)), "01");

  reset();
  write(TALO, 2);
  write(TAHI, 0);
  write(CRA, 0x21);                                // counts CNT
  string s;
  for (int i = 0; i < 7; i++) {
    pins.cnt = 0; idle(4);
    pins.cnt = 1; idle(4);
    s += hex(read(TALO)) + " ";
  }
  expect("timer A counts CNT, and here 0 can be seen", s, "01 00 02 01 00 02 01 ");

  reset();
  write(TALO, 1); write(TAHI, 0);
  write(TBLO, 5); write(TBHI, 0);
  write(CRB, 0x41);                                // counts timer A
  write(CRA, 0x01);
  expect("timer B counts timer A", reads(TBLO, 20), "05 05 05 05 04 04 03 03 02 02 01 01 00 05 05 05 04 04 03 03");
}

static void interrupts() {
  topic = "interrupts";
  reset();
  write(ICR, 0x81);
  write(TALO, 5);
  write(TAHI, 0);
  write(CRA, 0x09);                                // once
  expect("IRQ from timer A", Picture().run(14).irq, "#######.......");
  expect("ICR", hex(read(ICR)), "81");
  idle();
  expect("reading clears it", hex(read(ICR)), "00");
  expect("and lets go of IRQ", string(high.irq_n ? "#" : "."), "#");

  write(ICR, 0x01);                                // mask off
  write(TAHI, 0);
  idle(14);
  expect("without the mask only the flag is set", hex(read(ICR)), "01");

  write(ICR, 0x90);
  pins.flag = 0;
  expect("IRQ from FLAG falling", Picture().run(8).irq, "##......");
  read(ICR);
  pins.flag = 1;
  expect("not from rising", Picture().run(8).irq, "########");

  // The timer runs out in the cycle in which ICR is read
  string s;
  for (int wait = 3; wait < 10; wait++) {
    reset();
    write(ICR, 0x81);
    write(TALO, 5);
    write(TAHI, 0);
    write(CRA, 0x09);
    idle(wait);
    uint8_t icr = read(ICR);
    s += hex(icr) + (high.irq_n ? "#" : ".");
    idle(2);
    s += "-" + hex(read(ICR)) + " ";
  }
  // Too early for the first read, but it is not lost: IRQ comes and the second read gets it
  expect("ICR read around the underflow", s, "00#-00 00#-81 00#-81 00#-81 81.-00 81.-00 81.-00 ");
}

static void time_of_day() {
  topic = "TOD";
  reset();
  tod_pulses(2);
  expect("stands still after a reset", hex(tod(), 6), "000000");
  set_tod(0x12, 0x34, 0x56);
  idle(8);
  tod_pulses(3);
  expect("runs after a write to the low byte", hex(tod(), 6), "123459");
  write(TODHI, 0x12);
  tod_pulses(3);
  expect("stops with a write to the high byte", hex(tod(), 6), "123459");

  set_tod(0x00, 0x00, 0xFF);
  idle(8);
  read(TODHI);
  tod_pulses(1);
  string s = hex(read(TODMID)) + hex(read(TODLO));
  expect("frozen from high byte to low byte", s, "00ff");
  expect("but not stopped", hex(tod(), 6), "000100");

  // The carry into bit 12 is late
  set_tod(0x00, 0x0F, 0xFF);
  idle(8);
  pins.tod = 0; idle(8);
  pins.tod = 1;
  string middle;
  for (int i = 0; i < 24; i++) middle += hex(read(TODMID)) + " ";
  size_t zeros = 0;
  for (size_t at = 0; (at = middle.find("00 ", at)) != string::npos; at += 3) zeros++;
  expect("from $000FFF by way of $000000", middle.substr(0, 2) + " " + middle.substr(middle.size() - 3, 2), "0f 10");
  expect("for four cycles", std::to_string(zeros), "4");

  reset();
  write(CRB, 0x80);
  write(TODHI, 0); write(TODMID, 0); write(TODLO, 2);      // the alarm
  write(CRB, 0x00);
  set_tod(0, 0, 0);
  read(ICR);
  write(ICR, 0x84);
  tod_pulses(1);
  expect("no alarm at 1", hex(read(ICR)), "00");
  tod_pulses(1);
  expect("alarm at 2", hex(read(ICR)), "84");
  tod_pulses(1);
  expect("only once", hex(read(ICR)), "00");
}

static void serial_port() {
  topic = "serial port";
  reset();
  write(ICR, 0x88);
  write(TALO, 1);
  write(TAHI, 0);
  write(CRA, 0x41);
  write(SDR, 0xA5);
  Picture out = Picture().run(44);
  expect("$A5 out, CNT", out.cnt, "####..##..##..##..##..##..##..##..##########");
  expect("$A5 out, SP ", out.sp, "....####....####........####....############");
  expect("$A5 out, IRQ", out.irq, "##################################..........");

  // Two bytes, the second written while the first goes out. CNT shows no gap.
  write(SDR, 0x00);
  idle(10);
  write(SDR, 0xFF);
  Picture two = Picture().run(70);
  expect("two bytes, CNT", two.cnt, "##..##..##..##..##..##..##..##..##..##..##..##..##..##..##############");
  expect("two bytes, SP ", two.sp, "..........................############################################");

  reset();
  write(ICR, 0x88);
  string irq;
  for (int bit = 7; bit >= 0; bit--) {
    pins.cnt = 0; pins.sp = 0xC3 >> bit & 1; idle(4);
    pins.cnt = 1; idle(4);
    idle(4);
    irq += high.irq_n ? '#' : '.';
  }
  expect("IRQ after each bit in", irq, "#######.");
  expect("$C3 in", hex(read(SDR)), "c3");
}

// The chip needs more than a cycle for some things. This is what a second access then does.
static void back_to_back() {
  topic = "in consecutive cycles";
  write(DDRB, 0xFF);
  idle(8);
  Picture p;
  for (int i = 0; i < 4; i++) { read(PRB); p.add(); }
  expect("PRB four times, PC", p.run(8).pc, "###..#######");

  reset();
  write(TALO, 9); write(TAHI, 0);
  write(CRA, 0x41);
  write(SDR, 0xFF);
  write(SDR, 0x0F);                                // in time for the first byte
  string sp = Picture().run(150).sp;
  expect("SDR twice, SP", string(1, sp[0]) + " " + std::to_string(sp.find('#')), ". 91");

  reset();
  pins.flag = 0;
  idle(4);
  write(ICR, 0x01);
  write(ICR, 0x90);
  expect("ICR twice: IRQ is there when E rises", string(low.irq_n ? "#" : ".") + (high.irq_n ? "#" : "."), "#.");
  pins.flag = 1;

  reset();
  set_tod(0x11, 0x22, 0x33);
  idle(8);
  read(TODHI); read(TODLO); read(TODHI);           // does not freeze it again
  tod_pulses(1);
  expect("TODLO then TODHI, read", hex(read(TODLO)), "34");
  write(TODLO, 0x40);
  write(TODHI, 0x50);                              // does not stop it again
  tod_pulses(1);
  expect("TODLO then TODHI, written", hex(tod(), 6), "502241");

  reset();
  write(TALO, 20); write(TAHI, 0);
  write(CRA, 0x10);
  write(CRA, 0x01);                                // takes the load back
  idle(6);
  write(TALO, 40);
  write(CRA, 0x11);
  write(CRA, 0x01);
  expect("CRA twice, and no load", hex(read(TALO)), "0c");
}

int main(int argc, char **argv) {
#ifdef CHIP
  if (argc > 1) cia = new Chip(argv[1]);
  else
#endif
  cia = new Fpga;
  for (auto test : {after_reset, ports, timers, interrupts, time_of_day, serial_port, back_to_back}) {
    reset();
    test();
  }
  printf("%s: %d passed, %d failed\n", argc > 1 ? "8520R4" : "FPGA", passed, failed);
  return failed != 0;
}
