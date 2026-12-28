#!/usr/bin/env python3
"""Split a Flash projector .exe into the Flash Player stub and the game SWF, or join them back together.

A Flash "projector" is the standalone Flash Player with the game's SWF appended, followed by an 8-byte
trailer: the magic number 0xFA123456 and the SWF's length (both little-endian 32-bit).

  projector.py split GAME.exe STUB_OUT.exe SWF_OUT.swf
  projector.py join  STUB.exe GAME.swf OUT.exe
"""
from pathlib import Path
import struct
import sys

MAGIC = 0xFA123456


def check_swf(data):
    if len(data) < 8 or data[:3] not in (b"FWS", b"CWS", b"ZWS"):
        sys.exit("missing or invalid SWF header")


def split(exe, stub_out, swf_out):
    data = Path(exe).read_bytes()
    if len(data) < 8:
        sys.exit(f"{exe} is too short for a projector trailer")
    magic, length = struct.unpack("<II", data[-8:])
    if magic != MAGIC:
        sys.exit(f"{exe} is not a Flash projector (trailer magic {magic:#x})")
    start = len(data) - 8 - length
    if start <= 0:
        sys.exit(f"{exe} has an invalid embedded SWF length")
    swf = data[start:-8]
    check_swf(swf)
    Path(stub_out).write_bytes(data[:start])
    Path(swf_out).write_bytes(swf)
    print(f"SWF version {swf[3]}, {length} bytes -> {swf_out}")


def join(stub, swf, out):
    s = Path(stub).read_bytes()
    w = Path(swf).read_bytes()
    if not s:
        sys.exit("empty projector stub")
    check_swf(w)
    Path(out).write_bytes(s + w + struct.pack("<II", MAGIC, len(w)))
    print(f"wrote {out}")


if __name__ == "__main__":
    if len(sys.argv) == 5 and sys.argv[1] == "split":
        split(*sys.argv[2:])
    elif len(sys.argv) == 5 and sys.argv[1] == "join":
        join(*sys.argv[2:])
    else:
        sys.exit(__doc__)
