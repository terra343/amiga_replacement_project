| SPDX-License-Identifier: CC-BY-NC-4.0
| Copyright 2027 Renee Cousins, The Buffee project
|
| Boot block of the hires HAM demo. Loads both pictures, takes over the machine
| and shows one. The left mouse button changes to the other. Reset to leave.
|
| Needs PAL and 512 KB. GREEN_SIZE, GREEN_COPPER, ROTATE_COPPER (offsets), SIZE
| (bytes, a multiple of 512) come from make_disk.py.

        .equ    AllocMem, -198
        .equ    Forbid,   -132
        .equ    DoIO,     -456

        .text
        .ascii  "DOS\0"
        .long   0                       | checksum, by make_disk.py
        .long   880

start:  move.l  %a1,%a3                 | the request of trackdisk.device
        move.l  4.w,%a6
        move.l  #SIZE,%d0
        moveq   #2,%d1                  | MEMF_CHIP
        jsr     AllocMem(%a6)
        tst.l   %d0
        beq     fail
        move.l  %d0,%a4

        move.l  %a3,%a1
        move.w  #2,28(%a1)              | CMD_READ
        move.l  #SIZE,36(%a1)
        move.l  %a4,40(%a1)
        move.l  #1024,44(%a1)
        jsr     DoIO(%a6)
        tst.l   %d0
        bne     fail
        move.l  %a3,%a1
        move.w  #9,28(%a1)              | TD_MOTOR, off
        clr.l   36(%a1)
        jsr     DoIO(%a6)
        jsr     Forbid(%a6)

        move.l  %a4,%d2                 | planes
        move.l  #GREEN_COPPER,%d3
        bsr     planes
        move.l  %a4,%d2
        add.l   #GREEN_SIZE,%d2
        move.l  #ROTATE_COPPER,%d3
        bsr     planes

        lea     0xDFF000,%a5
        move.w  #0x7FFF,0x9A(%a5)       | no interrupts
        bsr     frame
        move.w  #0x7FFF,0x96(%a5)       | no DMA
        lea     0x142(%a5),%a0          | SPRxCTL: no sprites either
        moveq   #7,%d0
1:      clr.w   (%a0)
        addq.l  #8,%a0
        dbra    %d0,1b

        move.l  #GREEN_COPPER,%d4
        move.l  #ROTATE_COPPER,%d5
show:   bsr     frame
        move.l  %a4,%d0
        add.l   %d4,%d0
        move.l  %d0,0x80(%a5)           | COP1LC
        move.w  #0,0x88(%a5)            | COPJMP1
        move.w  #0x8380,0x96(%a5)       | bitplanes and copper
        exg     %d4,%d5
1:      bsr     frame                   | until the button is up, then down
        btst    #6,0xBFE001
        beq     1b
2:      bsr     frame
        btst    #6,0xBFE001
        bne     2b
        bra     show

| The next line 300, in the vertical blank
frame:  move.l  4(%a5),%d0
        and.l   #0x1FF00,%d0
        cmp.l   #300<<8,%d0
        beq     frame
1:      move.l  4(%a5),%d0
        and.l   #0x1FF00,%d0
        cmp.l   #300<<8,%d0
        bne     1b
        rts

| Plane pointers of the list at offset d3: four planes from d2 on, 256 lines each. The size of a
| plane follows from where the list starts.
planes: move.l  %a4,%a0
        add.l   %d3,%a0
        move.l  %a0,%d0
        sub.l   %d2,%d0
        lsr.l   #2,%d0                  | bytes per plane
        moveq   #3,%d7
        lea     32(%a0),%a0             | behind 8 other MOVEs
1:      swap    %d2
        move.w  %d2,2(%a0)
        swap    %d2
        move.w  %d2,6(%a0)
        add.l   %d0,%d2
        addq.l  #8,%a0
        dbra    %d7,1b
        rts

fail:   moveq   #-1,%d0
        rts
