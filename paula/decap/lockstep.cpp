// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The FPGA design and the transistors of the 8364R7 side by side, on the same pins, with random
// software, a disk, a serial line and whatever else there is outside. All pins are compared four
// times per CCK.
//
//   lockstep <netlist> <seed> <cycles> [first cycle to print]       COV=1 shows what was covered

#include <map>
#include "../sim/fpga.h"
#include "chip.h"

// ---- random numbers
static uint32_t state;
static uint32_t rnd() { state ^= state << 13; state ^= state >> 17; state ^= state << 5; return state; }
static int      upto(int n) { return (rnd() >> 3) % n; }
static bool     chance(int per_1000) { return upto(1000) < per_1000; }
template <size_t N> static int one_of(const int (&list)[N]) { return list[upto(N)]; }

static const int READS[]  = {DSKDATR, ADKCONR, POT0DAT, POT1DAT, POTGOR, SERDATR, DSKBYTR, INTENAR, INTREQR};
static const int WRITES[] = {DSKLEN, DSKDAT, SERDAT, SERPER, POTGO, DSKSYNC, DMACON, INTENA, INTREQ, ADKCON};

static string name(int reg) {
  static const map<int, string> names = {
    {DSKDATR, "DSKDATR"}, {ADKCONR, "ADKCONR"}, {POT0DAT, "POT0DAT"}, {POT1DAT, "POT1DAT"}, {POTGOR, "POTGOR"},
    {SERDATR, "SERDATR"}, {DSKBYTR, "DSKBYTR"}, {INTENAR, "INTENAR"}, {INTREQR, "INTREQR"}, {DSKLEN, "DSKLEN"},
    {DSKDAT, "DSKDAT"}, {SERDAT, "SERDAT"}, {SERPER, "SERPER"}, {POTGO, "POTGO"}, {STREQU, "STREQU"}, {STRVBL, "STRVBL"},
    {STRHOR, "STRHOR"}, {DSKSYNC, "DSKSYNC"}, {DMACON, "DMACON"}, {INTENA, "INTENA"}, {INTREQ, "INTREQ"}, {ADKCON, "ADKCON"}};
  auto it = names.find(reg);
  if (it != names.end()) return it->second;
  if (reg >= 0xA4 && reg <= 0xDA && (reg & 15) >= 4 && (reg & 15) <= 10)
    return string("AUD") + char('0' + (reg - 0xA0) / 16) + (const char *[]){"LEN", "PER", "VOL", "DAT"}[((reg & 15) - 4) / 2];
  return "-";
}

// ---- What the software and the rest of the world do for a while
struct Mood {
  int access, dma, line, left;
  int weight[26], reads;
  int disk, serial, pins;
  int track, started;                              // 1 reads from the disk, 2 writes
  bool fast;
  int serper;

  void next() {
    access = one_of({20, 60, 150, 400, 800});
    dma    = one_of({0, 30, 100, 300});            // words for the sound channels
    line   = one_of({24, 30, 40, 227});
    reads  = one_of({200, 400, 700});
    for (int &w : weight) w = upto(3) ? 0 : 1 + upto(4);
    weight[upto(26)] += 3;
    weight[6]++; weight[8]++; weight[9]++;
    disk   = upto(3);                              // nothing, bits, noise
    serial = upto(3);
    pins   = one_of({0, 2, 20, 200});
    left   = 100 + upto(2000);
    track  = upto(3);
    started = 0;
    if (track) {                                   // nothing else touches these then
      weight[0] = weight[6] = 0;
      if (track == 1) disk = 1;
      line = one_of({24, 30, 40});
      left += 1500;
    }
  }
  int reg() {
    if (chance(reads)) return READS[upto(9)];
    int total = 0, r = 0;
    for (int w : weight) total += w;
    for (total = upto(total); (total -= weight[r]) >= 0; r++);
    return r < 10 ? WRITES[r] : 0xA4 + (r - 10) / 4 * 16 + (r - 10) % 4 * 2;
  }
};

static int sync_word = 0x4489;

// Values that make something happen soon
static uint16_t value(int reg) {
  switch (reg) {
    case DSKLEN:  return (chance(850) ? 0x8000 : 0) | (chance(400) ? 0x4000 : 0) | (chance(900) ? upto(12) : rnd() & 0x3FFF);
    case SERPER:  return (chance(300) ? 0x8000 : 0) | (chance(900) ? upto(30) : rnd() & 0x7FFF);
    case SERDAT:  return chance(600) ? 0x100 | (rnd() & 0xFF) : rnd() & 0x3FF;
    case DSKSYNC: return sync_word = chance(600) ? 0x4489 : chance(500) ? 0xAAAA : rnd();
    case DMACON:  return (chance(750) ? 0x8200 : 0) | (rnd() & 0x1F);
    case INTENA:  return (chance(700) ? 0xC000 : 0) | (rnd() & rnd() & 0x3FFF);
    case INTREQ:  return (chance(150) ? 0x8000 : 0) | (rnd() & (chance(300) ? 0x7FFF : 0x3FFF));
    case ADKCON:  return (chance(450) ? 0x8000 : 0) | (rnd() & (chance(800) ? 0x77FF & rnd() : 0x7FFF));
    case POTGO:   return rnd() & (chance(500) ? 0xFF01 : 1);
  }
  switch (reg & 15) {
    case 4:  return chance(900) ? upto(6) : rnd();
    case 6:  return chance(900) ? upto(40) : chance(500) ? 0 : rnd();
    case 8:  return upto(3) ? upto(70) : rnd();
    default: return chance(700) ? upto(100) * 0x101 ^ rnd() % 3 : rnd();
  }
}

// ---- A disk: bits of 2 or 4 us, with a speed of its own, and the sync word now and then
struct Disk {
  double at = 100;
  int    word = 0, left = 0, low = 0;
  bool   slots(long slot, int kind, bool fast) {   // the level of DKRD
    if (kind == 2) { if (chance(6)) low = 6 + upto(12); }
    else if (kind == 1 && slot >= at) {
      if (!left) { word = upto(3) ? (rnd() & 0x5555) : sync_word; left = 16; }
      if (word >> 15 & 1) low = 12;
      word <<= 1; left--;
      at = max(at, slot - 1000.0) + (fast ? 112 : 224) * (0.97 + upto(60) / 1000.0);
    }
    if (low) low--;
    return !low;
  }
};

// ---- Someone who sends bytes
struct Talker {
  long at = 0;
  int  bits = 0, left = 0;
  bool level = true;
  bool cycle(long now, int kind, int period, bool nine) {
    if (kind == 2) { if (chance(50)) level = !level; }
    else if (kind == 1 && now >= at) {
      if (!left) {
        if (chance(970)) { at = now + 1; return level = true; }
        left = nine ? 11 : 10; bits = (rnd() & (nine ? 0x1FF : 0xFF)) << 1 | 1 << (nine ? 10 : 9);
        if (chance(50)) bits = 0;
      }
      level = bits & 1; bits >>= 1; left--;
      at = now + period + 1;
    }
    return level;
  }
};

int main(int argc, char **argv) {
  if (argc < 4) { fprintf(stderr, "lockstep <netlist> <seed> <cycles> [first cycle to print]\n"); return 2; }
  state       = atoi(argv[2]) * 2654435761u + 12345;
  long cycles = atol(argv[3]), print = argc > 4 ? atol(argv[4]) : 1L << 40;

  static Chip chip(argv[1]);
  static Fpga fpga;
  Pins   pins;
  Mood   mood;
  Disk   disk;
  Talker talker;
  mood.next();

  // What the chip wakes up with is anybody's guess. This gives every register a value.
  vector<pair<int, int>> start = {{SERPER, 5}, {DSKSYNC, 0x4489}, {POTGO, 1}, {DMACON, 0x8210}, {INTREQ, 0x7FFF},
                                  {DSKLEN, 0xC008}, {NOTHING, 0}, {NOTHING, 0}};
  for (int i = 0; i < 4; i++) { start.push_back({DSKDAT, i}); for (int k = 0; k < 4; k++) start.push_back({NOTHING, 0}); }
  for (int c = 0; c < 4; c++) for (int r : {2, 1, 0, 3}) start.push_back({AUD0LEN + 16 * c + 2 * r, r == 1 ? 4 : 2});
  const int WARM_UP = 900;

  map<string, long> covered, wrong;
  long differences = 0, resets = 0, cycle;
  int  reset = 0, since_line = 0, serper = 5, lines = 0;
  bool fast = false;

  for (cycle = -WARM_UP; cycle < cycles; cycle++) {
    bool warm = cycle < -20;
    if (cycle >= 0 && !reset && chance(1) && chance(atoi(argv[2]) % 4 ? 100 : 1000)) { reset = 11 + upto(30); resets++; }
    bool res_n = cycle >= -WARM_UP + 20 && reset <= 10;
    if (reset) reset--;
    if (!mood.left--) mood.next();

    // One thing per cycle on the bus
    int  reg = NOTHING, data = 0;
    bool write = false;
    since_line++;
    if (since_line >= mood.line) {
      since_line = 0;
      reg = chance(20) ? NOTHING : ++lines % 20 ? STRHOR : one_of({STREQU, STRVBL});
    } else if (warm) {
      if (cycle >= -WARM_UP + 40 && !start.empty()) {
        reg = start[0].first; data = start[0].second; write = reg != NOTHING;
        start.erase(start.begin());
      }
      if (cycle == -40) { reg = DMACON; data = 0x7FFF; write = true; }
    } else if (cycle < 0) {
    } else if (mood.track && mood.started < 3) {
      static const int regs[] = {DMACON, DSKLEN, DSKLEN};  // it only starts with the second one
      reg = regs[mood.started]; write = true;
      data = mood.started == 0 ? 0x8210 : (mood.track == 2 ? 0xC000 : 0x8000) | (2 + upto(40));
      mood.started++;
    } else if (mood.track == 2 && since_line >= 8 && since_line <= 12 && since_line % 2 == 0 && chance(950)) {
      reg = DSKDAT; data = rnd() & (upto(2) ? 0x5555 : 0xFFFF); write = true;
    } else if (chance(mood.access)) {
      reg = mood.reg();
      write = reg >= DSKLEN;
      data = value(reg) & 0xFFFF;
    } else if (chance(mood.dma)) {
      reg = AUD0DAT + 16 * upto(4); data = rnd() & 0xFFFF; write = true;
    }
    // A write to AUDxPER or AUDxVOL in a disk slot is more than Agnus can do. The chip would
    // put the AND of the disk's word and a modulating channel's on the bus.
    if (write && reg >= AUD0LEN && (reg & 15) >= 6 && (reg & 15) <= 8 && since_line >= 8 && since_line <= 12) {
      reg = NOTHING; write = false;
    }
    if (write && reg == SERPER) serper = data;
    if (write && reg == ADKCON && data & 0x100) fast = data >> 15;

    bool rxd = talker.cycle(cycle, mood.serial, serper & 0x7FFF, serper >> 15);
    int  move = mood.pins && chance(mood.pins) ? upto(3) : -1;

    for (int slot = 0; slot < 16; slot++) {
      if (slot == 1)  { pins.rga = reg >> 1; pins.drive_data = 0; pins.res_n = res_n; pins.rxd = rxd; }
      if (slot == 2 && move == 0) { pins.pot = rnd() & 15; pins.pot_drive = upto(3) ? 15 : rnd() & 15; }
      if (slot == 2 && move == 1) { pins.int2_n = upto(3); pins.int3_n = upto(3); pins.int6_n = upto(3); }
      if (slot == 13) { pins.drive_data = write && !fpga.levels().drives; pins.data = data; }
      bool dkrd = disk.slots((cycle + WARM_UP) * 16 + slot, mood.disk, fast);
      if (slot % 4 == 2) pins.dkrd_n = dkrd;       // not together with the clocks
      fpga.slot(slot, pins);
      chip.slot(slot, pins);
      if (slot % 4 != 3) continue;

      Levels c = chip.levels(), f = fpga.levels();
      auto compare = [&](const char *pin, int chip_has, int fpga_has) {
        if (chip_has == fpga_has || cycle < 0) return;
        differences++;
        if (wrong[pin]++ < 3 || cycle >= print)
          printf("cycle %ld slot %-2d %-6s chip %04x  fpga %04x   (%s %04x)\n", cycle, slot, pin,
                 chip_has & 0xFFFF, fpga_has & 0xFFFF, name(reg).c_str(), write ? data : 0);
      };
      compare("IPL", c.ipl_n, f.ipl_n);
      compare("DMAL", c.dmal, f.dmal);
      compare("TXD", c.txd, f.txd);
      compare("DKWD", c.dkwd_n, f.dkwd_n);
      compare("DKWE", c.dkwe, f.dkwe);
      for (int i = 0; i < 4; i++) compare((string("AUD") + char('0' + i)).c_str(), c.sound[i], f.sound[i]);
      compare("drives", c.drives, f.drives);
      if (slot > 3 && f.drives && c.drives) compare("DB", c.data, f.data);
      if (slot == 15 && cycle >= 0) {
        if (f.drives && name(reg) == "-") covered["disk slot"]++;
        if (reg != NOTHING) covered[name(reg)]++;
        covered["DMAL"] += f.dmal; covered["DKWE"] += f.dkwe; covered["DKWD"] += !f.dkwd_n; covered["TXD"] += !f.txd;
        for (int i = 0; i < 4; i++) covered[string("sound ") + char('0' + i)] += f.sound[i] != 0;
        for (int i = 1; i < 7; i++) if (f.ipl_n == 7 - i) covered[string("level ") + char('0' + i)]++;
      }
      if (slot == 15 && cycle >= print)
        printf("%6ld %-8s %04x  ipl %d%d dmal %d%d txd %d%d dkw %d%d we %d%d db %04x %04x  aud %4d %4d %4d %4d | %4d %4d %4d %4d\n", cycle,
               name(reg).c_str(), write ? data : 0, c.ipl_n, f.ipl_n, c.dmal, f.dmal, c.txd, f.txd, c.dkwd_n, f.dkwd_n, c.dkwe, f.dkwe,
               c.data, f.data, c.sound[0], c.sound[1], c.sound[2], c.sound[3], f.sound[0], f.sound[1], f.sound[2], f.sound[3]);
    }
    if (differences && cycle >= print + 60 && !getenv("ALL")) break;
    if (differences && argc <= 4 && !getenv("ALL")) break;
  }

  printf("seed %s: %ld cycles, %ld resets, %ld differences\n", argv[2], cycle, resets, differences);
  for (auto &w : wrong) printf("   %-8s %ld\n", w.first.c_str(), w.second);
  if (getenv("COV")) for (auto &c : covered) printf("   %-14s %ld\n", c.first.c_str(), c.second);
  return differences != 0;
}
