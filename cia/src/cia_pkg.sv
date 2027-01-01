// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// Types shared by the blocks of the CIA. Inside, 1 always means "yes"; the
// polarity of the socket stays in top.sv.

package cia_pkg;

  // The input pins
  typedef struct packed {
    logic       e;                   // the clock, PHI2 on the 8520, E on the 68000
    logic       cs, read;
    logic [3:0] rs;
    logic [7:0] data;
    logic       reset;

    logic [7:0] pa, pb;
    logic       flag;                // falls for an interrupt
    logic       tod;
    logic       cnt, sp;             // as on the pin, 1 is high
  } pins_t;

  // The registers. 11 does not exist and reads $FF.
  typedef enum logic [3:0] {
    PRA, PRB, DDRA, DDRB,
    TALO, TAHI, TBLO, TBHI,
    TODLO, TODMID, TODHI, NONE,
    SDR, ICR, CRA, CRB
  } reg_t;

  // CRA and CRB. The top three bits mean something else in each of them.
  typedef struct packed {
    logic [2:0] source;              // A: -, serial port is output, count CNT    B: TODHI.. is the alarm, what to count
    logic       load;                // strobe, always reads 0
    logic       one_shot;
    logic       toggle;              // the port pin toggles instead of giving pulses
    logic       pin;                 // the timer drives PB6 or PB7
    logic       start;
  } control_t;

endpackage
