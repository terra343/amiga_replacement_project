#!/usr/bin/env python3
# SPDX-License-Identifier: CC-BY-NC-4.0
# Copyright 2027 Renee Cousins, The Buffee project
"""check.py name...     compares name.ppm, out of denise.sv, with what make.py expects, and writes
name_pins.png, the pixels as they are, and name_eye.png, as they look from a distance: the two
pixels of a pair merged, and the picture twice as bright."""
import sys
import numpy as np
from PIL import Image

wrong = 0
for name in sys.argv[1:]:
    want = np.load(name + '.npz')['want'].astype(int) * 17
    h, w, _ = want.shape
    x = (716 - w) // 2 + 34                               # the picture is not in the middle of the 716
    got = np.asarray(Image.open(name + '.ppm'))[4:4 + h, x:x + w]
    bad = (got != want).any(-1).sum()
    wrong += bad
    print('%s: %d of %d pixels differ' % (name, bad, h * w))
    light = (got / 255.) ** 2.2
    eye = (np.clip(light[:, 0::2] + light[:, 1::2], 0, 1) ** (1 / 2.2) * 255).round().astype(np.uint8)
    Image.fromarray(eye.repeat(2, 0).repeat(2, 1)).save(name + '_eye.png')
    Image.fromarray(got.repeat(2, 0)).save(name + '_pins.png')
sys.exit(1 if wrong else 0)
