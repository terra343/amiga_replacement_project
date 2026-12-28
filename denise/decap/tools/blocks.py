"""Regions of sheet 1 emitted as stand-alone sub-netlists (gen/blk_<name>.v)
for unit testing.  Nets crossing the region boundary become ports."""
BLOCKS = {
    # name:      (x1, y1, x2, y2) schematic mm
    'bplshift': (-1700.0, -810.0, 360.0, -430.0),   # 7f-7h bitplane data + shifters
}
