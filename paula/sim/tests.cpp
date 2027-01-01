// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// What the 8364 does, one thing at a time. Each line of a picture is one pin,
// each character one CCK: # is high, . is low.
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

static Device *paula;
static Pins    pins;
static Levels  now;                                // at the end of the last cycle
static bool    loop = false;                       // TXD is connected to RXD
static string  pulses;                             // DKWD, one character for 140 ns
static int     failed = 0, passed = 0;
static const char *topic = "";

// ---- the bus, one CCK at a time
static unsigned cycle(int reg, bool write, uint16_t data) {
  for (int slot = 0; slot < 16; slot++) {
    if (slot == 1) { pins.rga = reg >> 1; pins.drive_data = 0; if (loop) pins.rxd = now.txd; }
    if (slot == 13) { pins.drive_data = write; pins.data = data; }
    paula->slot(slot, pins);
    if (slot % 8 == 7) pulses += paula->levels().dkwd_n ? '.' : '#';
  }
  now = paula->levels();
  return now.data;
}
static void     write(int reg, unsigned data) { cycle(reg, true, data); }
static unsigned read(int reg) { return cycle(reg, false, 0); }
static void     idle(int cycles = 1) { while (cycles-- > 0) cycle(NOTHING, false, 0); }
static void     line(int cycles = 30) { cycle(STRHOR, false, 0); idle(cycles - 1); }

static void reset() {
  pins = Pins();
  loop = false;
  pins.res_n = 0;
  idle(20);
  pins.res_n = 1;
  idle(20);
  for (int i = 0; i < 10; i++) line();             // the pot pins are discharged for 8 lines
  write(INTREQ, 0x7FFF);
  idle(4);
}

// ---- what is expected
static void expect(const char *what, const string &got, const string &wanted) {
  if (got == wanted) { passed++; return; }
  failed++;
  printf("%s, %s\n   got    %s\n   wanted %s\n", topic, what, got.c_str(), wanted.c_str());
}
static string hex(unsigned v, int digits = 4) { char b[16]; snprintf(b, sizeof b, "%0*x", digits, v); return b; }
static string num(int v) { return std::to_string(v); }

// Something in each of the next cycles
template <class F> static string picture(int cycles, F pin) {
  string s;
  while (cycles--) { idle(); s += pin() ? '#' : '.'; }
  return s;
}
static auto dmal = [] { return now.dmal; };

// ---- the tests
static void after_reset() {
  topic = "after a reset";
  string all;
  for (int r : {ADKCONR, POTGOR, SERDATR, DSKBYTR, INTENAR, INTREQR}) all += hex(read(r)) + " ";
  expect("ADKCONR POTGOR SERDATR DSKBYTR INTENAR INTREQR", all, "0000 5500 3bff 9000 0000 0000 ");
  read(NOTHING);
  expect("nobody has the bus", now.drives ? "driven" : "free", "free");
}

static void control() {
  topic = "set and clear";
  write(ADKCON, 0xFFFF); write(ADKCON, 0x0F0F);
  expect("ADKCON", hex(read(ADKCONR)), "70f0");
  write(INTENA, 0xC123); write(INTENA, 0x0021);
  expect("INTENA", hex(read(INTENAR)), "4102");
  write(INTREQ, 0x8081);
  expect("INTREQ", hex(read(INTREQR)), "0081");
}

static void interrupts() {
  topic = "interrupts";
  string levels;
  write(INTENA, 0xFFFF);
  for (int bit = 0; bit < 15; bit++) {
    write(INTREQ, 0x7FFF);
    write(INTREQ, 0x8000 | 1 << bit);
    idle(4);
    levels += num(7 - now.ipl_n);
  }
  expect("level of bits 0 to 14", levels, "111233344445566");
  write(INTREQ, 0x7FFF);
  write(INTENA, 0x4000);
  write(INTREQ, 0xA000);
  idle(4);
  expect("without the master enable", num(7 - now.ipl_n), "0");
  write(INTENA, 0xE000);
  string s;
  for (int i = 0; i < 4; i++) { idle(); s += num(7 - now.ipl_n); }
  expect("how fast", s, "0666");

  write(INTREQ, 0x7FFF);
  pins.int2_n = 0;
  s = "";
  for (int i = 0; i < 6; i++) s += hex(read(INTREQR)) + " ";
  expect("INT2 to INTREQ", s, "0000 0000 0000 0008 0008 0008 ");
  write(INTREQ, 0x0008);
  expect("as long as the pin is low it comes back", hex(read(INTREQR)), "0008");
  pins.int2_n = 1;

  idle(4);
  write(INTREQ, 0x7FFF);
  line(); cycle(STRVBL, false, 0); idle();
  expect("vertical blank", hex(read(INTREQR)), "0020");
  write(INTREQ, 0x7FFF);
  idle(30); cycle(STRVBL, false, 0); idle();
  expect("only once in a frame", hex(read(INTREQR)), "0000");
}

static void serial_port() {
  topic = "serial port";
  loop = true;
  write(SERPER, 9);
  write(SERDAT, 0x1A5);
  string bits;
  for (int i = 0; i < 11; i++) { idle(5); bits += now.txd ? '1' : '0'; idle(5); }
  expect("start, 8 bits, stop", bits, "01010010111");
  expect("interrupts, sent and received", hex(read(INTREQR) & 0x0801), "0801");
  expect("SERDATR", hex(read(SERDATR)), "7ba5");
  write(INTREQ, 0x0800);
  write(SERDAT, 0x15A); idle(4); write(SERDAT, 0x13C);
  expect("SERDATR with one sent and one waiting", hex(read(SERDATR)), "03a5");
  idle(220);
  expect("received two and took none", hex(read(SERDATR)), "fb3c");
  write(INTREQ, 0x0800); idle(2);
  expect("RBF cleared with INTREQ", hex(read(SERDATR)), "3b3c");

  write(SERPER, 0x8009);
  write(SERDAT, 0x3C3);
  idle(150);
  expect("nine bits", hex(read(SERDATR)), "7bc3");
  write(ADKCON, 0x8800);
  idle(2);
  expect("UARTBRK", now.txd ? "1" : "0", "0");
}

// Samples of channel 0, once each
static string heard(int channel, int cycles) {
  string s;
  for (int last = 999; cycles--; idle()) if (now.sound[channel] != last) s += num(last = now.sound[channel]) + " ";
  return s;
}
static void channel(int c, int length, int period, int volume) {
  write(AUD0LEN + 16 * c, length);
  write(AUD0PER + 16 * c, period);
  write(AUD0VOL + 16 * c, volume);
}

static void sound() {
  topic = "sound";
  channel(0, 1, 20, 64);
  idle(2);
  write(AUD0DAT, 0x407F);
  idle(1);
  expect("without DMA, first word", hex(read(INTREQR)), "0080");
  write(INTREQ, 0x0080);
  write(AUD0DAT, 0x80FF);
  expect("four bytes of 20 cycles", heard(0, 100), "64 127 -128 -1 ");

  // Full for 64, and volume cycles out of 64 below that
  string s;
  for (int v : {0, 1, 17, 63, 64, 127}) {
    write(AUD0VOL, v); idle(70);
    int on = 0;
    for (int i = 0; i < 640; i++) { idle(); on += now.sound[0] != 0; }
    s += num(on) + " ";
  }
  expect("volume 0 1 17 63 64 127, cycles out of 640", s, "0 10 170 630 640 640 ");
}

static void sound_dma() {
  topic = "sound with DMA";
  channel(1, 3, 40, 64);
  write(DMACON, 0x8202);
  idle(4);
  // the strobe, 3 pairs for the disk and 4 for the channels
  cycle(STRHOR, false, 0);
  expect("DMAL: a word, and start over", picture(18, dmal), "..........##......");
  cycle(AUD0DAT + 16, true, 0x1111);               // goes nowhere
  idle(3);
  expect("interrupt at the start", hex(read(INTREQR)), "0100");
  write(INTREQ, 0x0100);
  cycle(STRHOR, false, 0);
  expect("the next word", picture(18, dmal), "...........#......");
  cycle(AUD0DAT + 16, true, 0x2030);
  idle(4);
  expect("plays", heard(1, 30), "32 ");
  string s;
  for (int word = 0; word < 5; word++) {
    cycle(STRHOR, false, 0);
    string p = picture(18, dmal);
    s += p.substr(10, 2) + " ";
    if (p[11] == '#') cycle(AUD0DAT + 16, true, 0x4050 + word);
    idle(60);
  }
  expect("five more, length is 3", s, ".# ## .# .# ## ");
  expect("interrupt at the end of the block", hex(read(INTREQR)), "0100");
}

static void modulation() {
  topic = "modulation";
  write(ADKCON, 0x8001);                           // channel 0 is the volume of 1
  channel(0, 1, 30, 64);
  channel(1, 1, 300, 0);
  write(AUD0DAT + 16, 0x5050);
  write(AUD0DAT, 64);
  string s = heard(1, 20);
  idle(320);
  expect("volume of 1 from 0", s + "/ " + heard(1, 20), "0 / 80 ");
  expect("channel 0 is silent", heard(0, 50), "0 ");
}

// ---- the disk. A bit is 2 us, 7 CCK; a flux change a short pulse
static void flux(unsigned word, int bits = 16) {
  for (int i = bits - 1; i >= 0; i--)
    for (int c = 0; c < 7; c++) { pins.dkrd_n = !(c >= 3 && c < 5 && (word >> i & 1)); idle(); }
  pins.dkrd_n = 1;
}

static void disk_read() {
  topic = "disk, reading";
  write(ADKCON, 0x9500);                           // MFM, WORDSYNC, 2 us
  write(DSKSYNC, 0x4489);
  write(DMACON, 0x8210);
  write(DSKLEN, 0x8002); write(DSKLEN, 0x8002);
  for (int i = 0; i < 6; i++) flux(0xAAAA);
  expect("no sync word yet", hex(read(INTREQR) & 0x1000), "0000");
  flux(0x4489);
  string bytes;
  for (unsigned word : {0x2AA9u, 0x5552u}) for (int shift : {12, 8, 4, 0}) {
    flux(word >> shift & 15, 4);
    unsigned b = read(DSKBYTR);
    if (b & 0x8000) bytes += hex(b) + " ";
  }
  expect("DSKBYTR", bytes, "c044 c02a c0a9 c055 ");
  expect("the interrupt of the sync word", hex(read(INTREQR) & 0x1002), "1000");
  flux(0xA, 4);
  cycle(STRHOR, false, 0);
  string p, words;
  for (int i = 0; i < 18; i++) { idle(); p += now.dmal ? '#' : '.'; if (now.drives) words += num(i + 1) + ":" + hex(now.data) + " "; }
  expect("DMAL: two words", p, ".....#.#..........");
  expect("cycle and word, without an address", words, "10:2aa9 12:5552 ");
  idle(2);
  expect("the interrupt at the end", hex(read(INTREQR) & 0x1002), "1002");
}

// DSKLEN 2 words, and the words when DMAL asks for them
static string written(int first, int second) {
  write(DSKLEN, 0xC002); write(DSKLEN, 0xC002);
  pulses = "";
  string enable;
  int words[] = {first, second}, n = 0;
  for (int l = 0; l < 20; l++) {
    cycle(STRHOR, false, 0);
    string p;
    for (int i = 1; i < 30; i++) {
      bool slot = i == 8 || i == 10 || i == 12;
      if (slot && n < 2 && p.substr(i - 7, 2) == "##") write(DSKDAT, words[n++]);
      else idle();
      p += now.dmal ? '#' : '.';
      enable += now.dkwe ? '#' : '.';
    }
  }
  // distances from pulse to pulse in 140 ns, and for how many cycles DKWE was there
  string s;
  for (size_t i = 0, last = 0; i < pulses.size(); i++)
    if (pulses[i] == '#' && (!i || pulses[i - 1] == '.')) { if (last) s += num(i - last) + " "; last = i; }
  size_t on = enable.find('#'), off = enable.rfind('#');
  return s + "/ " + (on == string::npos ? "-" : num(off - on + 1));
}

static void disk_write() {
  topic = "disk, writing";
  write(ADKCON, 0x9100);                           // MFM, 2 us
  write(DMACON, 0x8210);
  expect("no precompensation", written(0x4489, 0x5524), "56 42 56 42 28 28 28 28 42 42 / 317");
  expect("the interrupt at the end", hex(read(INTREQR) & 0x0002), "0002");
  write(ADKCON, 0xA000);
  expect("140 ns", written(0x4489, 0x5524), "56 42 56 43 27 28 28 27 43 42 / 216");
  write(ADKCON, 0xE000);
  expect("560 ns", written(0x4489, 0x5524), "56 42 56 46 24 28 28 24 46 42 / 215");
  write(ADKCON, 0x0100);
  expect("4 us", written(0x4489, 0x5524), "112 84 112 88 52 56 56 52 88 84 / 427");
}

static void pots() {
  topic = "pots";
  write(POTGO, 0x0001);
  string s;
  for (int i = 0; i < 9; i++) { line(); s += num(now.pot) + " "; }
  expect("the pins are low until the 8th line", s, "0 0 0 0 0 0 0 15 15 ");
  write(POTGO, 0x0001);
  pins.pot_drive = 15;
  int lines = 28;
  for (int level : {0, 1, 3, 7}) { pins.pot = level; idle(4); while (lines--) line(); lines = 10; }
  pins.pot = 15; idle(4); line();
  expect("POT0DAT, POT1DAT", hex(read(POT0DAT)) + " " + hex(read(POT1DAT)), "1e14 3228");
  expect("POTGOR", hex(read(POTGOR)), "5500");
  pins.pot_drive = 0;
  write(POTGO, 0x8E00); idle(3);                   // 0X high, 0Y low, 1X in, 1Y low
  expect("as outputs", hex(read(POTGOR)), "1400");
}

int main(int argc, char **argv) {
#ifdef CHIP
  if (argc > 1) paula = new Chip(argv[1]);
  else
#endif
  paula = new Fpga;
  for (auto test : {after_reset, control, interrupts, serial_port, sound, sound_dma, modulation, disk_read, disk_write, pots}) {
    reset();
    test();
  }
  printf("%s: %d passed, %d failed\n", argc > 1 ? "8364R7" : "FPGA", passed, failed);
  return failed != 0;
}
