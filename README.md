# Amiga Replacement Project

_"To make replacements for all the custom chips of the AMIGA, useable in any real AMIGA."_

All documentation is provided for the benefit of the community and the preservation of the original Amiga.

The files herein are presented as a work-in-progress.

ReAgnus as developed by Stephen Leary the patents and any documentation included here for reference and may be considered Public Domain. I claim no licensing on any of these.

Everything developed by the Buffee Project, including ReAgnus (code named Willoe), is under the [Creative Commons Attribution-NonCommercial 4.0 International License](LICENSE.md) (CC BY-NC 4.0). No part of which shall be used for any commercial gains without express and written permission from The Buffee Project.

Files that carry the copyright or license of someone else stay under the terms of their authors. Among them are:
- `paula/Paula.v`, based on work by Frederic Requin: GPL 3 or later
- `denise/unused`, by Frederic Requin and Dennis van Weeren: GPL 3 or later
- `agnus/tf`, by Stephen Leary
- `cia`, by Rodolphe de Saint Léger and Niklas Ekström
- `gary/Gary.v`, based on work by Matthias Heinrichs, and the files in `other`

This is an attempt to make clean Verilog sources for each chip on the Amiga. Unlike MiniMig and related implementations, this seeks to maintain perfect compatibility with the whole chip and the whole chip only to serve as a second-source to the slowly disappearing stock of Amiga chips. These will be drop-in replacements.

To view the plan of record for each chip, please visit the README.md for each project.

Much of the work is based on the excellent efforts of Dennis van Weeren and Frederic Requin (https://github.com/fredrequin).

Special thanks to Frank Wolf and ttlworks, and to the [6502.org forum](https://6502.org/forum/) that hosts their work, for the transistor level dissections of [Paula (8364R7)](https://6502.org/forum/viewtopic.php?t=7681) and [Super Denise (8373R4)](https://6502.org/forum/viewtopic.php?t=8947).

## OCS
Our OCS goal will include a 512KB Agnus, Denise and Paula supporting basic NTSC and PAL modes. OCS should be drop-in compatible with the Amiga 1000 "skinny" Agnus as well as the early "fat" Agnus on Amiga 500 and 2000 systems. Eventually we will have a DIP 48 solution for this as well.

## ECS
Expands the chip memory to 2MB with two common pin outs that are slightly incompatible with each other. Some bugs need to be supported but the weird limitations of productivity mode do not. The PLCC socketed PCB for Agnus will present a unique engineering challenge; the other chips remain DIP 48.

## AGA-on-ECS
This provides as much AGA functionality on either OCS or ECS based systems and retains the existing pinouts (and 16-bit data bus limitation). It should be possible to implement FP/EDO memory to get 2X increase and it might be possible to extend that to a 4X improvement with faster memory. We may also simply use SDRAM (3.3V SDR) and start with the fastest memory we can to achieve this.

## Vampire AGA
We'may also add to the AGA core some of the added features of the Vampire.
