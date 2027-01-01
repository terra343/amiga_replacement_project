#!/usr/bin/env python3
# SPDX-License-Identifier: CC-BY-NC-4.0
# Copyright 2027 Renee Cousins, The Buffee project
"""make_disk.py green.data rotate.data out.adf      needs m68k-elf-as, -ld and -objcopy"""
import os, struct, subprocess, sys

green, rotate = (open(f, 'rb').read() for f in sys.argv[1:3])
adf = sys.argv[3]
PLANES = {'green': 640 // 8 * 256 * 4, 'rotate': 576 // 8 * 256 * 4}
data = green + rotate
data += bytes(-len(data) % 512)
symbols = {'GREEN_SIZE': len(green), 'GREEN_COPPER': PLANES['green'], 'ROTATE_COPPER': len(green) + PLANES['rotate'], 'SIZE': len(data)}

here = os.path.dirname(os.path.abspath(__file__))
obj = adf + '.o'
subprocess.run(['m68k-elf-as', '-m68000', '-o', obj, here + '/boot.S'] + ['--defsym=%s=%d' % s for s in symbols.items()], check=True)
subprocess.run(['m68k-elf-ld', '-Ttext=0', '-e0', '-o', obj + '.elf', obj], check=True)
subprocess.run(['m68k-elf-objcopy', '-O', 'binary', '-j', '.text', obj + '.elf', obj + '.bin'], check=True)
boot = open(obj + '.bin', 'rb').read()
for f in (obj, obj + '.elf', obj + '.bin'): os.remove(f)
assert len(boot) <= 1024, 'boot block too long'
boot = bytearray(boot.ljust(1024, b'\0'))

total = 0
for (word,) in struct.iter_unpack('>I', boot):
    total += word
    total = (total & 0xFFFFFFFF) + (total >> 32)
struct.pack_into('>I', boot, 4, ~total & 0xFFFFFFFF)

disk = bytes(boot) + data
assert len(disk) <= 901120, 'does not fit'
open(adf, 'wb').write(disk.ljust(901120, b'\0'))
print('%s: %d bytes of boot block, %d of data' % (adf, len(bytes(boot).rstrip(b'\0')), len(data)))
