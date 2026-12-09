#!/usr/bin/env python3
"""Linux ICU bidi oracle for a synthetic fixture; does not exercise an iOS view."""
import ctypes
import ctypes.util
import re

name = ctypes.util.find_library("icuuc")
if not name:
    raise SystemExit("ICU libicuuc is unavailable")
match = re.search(r"\.so\.(\d+)", name)
if not match:
    raise SystemExit(f"Cannot determine ICU symbol version from {name}")
lib = ctypes.CDLL(name)
suffix = match.group(1)

def fn(name):
    return getattr(lib, f"{name}_{suffix}")

open_bidi = fn("ubidi_open")
open_bidi.restype = ctypes.c_void_p
set_para = fn("ubidi_setPara")
set_para.argtypes = [ctypes.c_void_p, ctypes.POINTER(ctypes.c_uint16), ctypes.c_int32,
                     ctypes.c_uint8, ctypes.c_void_p, ctypes.POINTER(ctypes.c_int32)]
visual_map = fn("ubidi_getVisualMap")
visual_map.argtypes = [ctypes.c_void_p, ctypes.POINTER(ctypes.c_int32), ctypes.POINTER(ctypes.c_int32)]
close_bidi = fn("ubidi_close")
close_bidi.argtypes = [ctypes.c_void_p]

source = "مرحبا 123 ABC عالم"
raw = source.encode("utf-16-le")
length = len(raw) // 2
units = (ctypes.c_uint16 * length).from_buffer_copy(raw)
result = (ctypes.c_int32 * length)()
error = ctypes.c_int32(0)
paragraph = open_bidi()
if not paragraph:
    raise SystemExit("ICU could not allocate bidi paragraph")
try:
    # Level 1 explicitly selects an RTL paragraph; ICU returns a visual-to-logical map.
    set_para(paragraph, units, length, 1, None, ctypes.byref(error))
    visual_map(paragraph, result, ctypes.byref(error))
    if error.value > 0:
        raise SystemExit(f"ICU bidi failed: UErrorCode {error.value}")
    mapping = list(result)
finally:
    close_bidi(paragraph)

expected = [17, 16, 15, 14, 13, 10, 11, 12, 9, 6, 7, 8, 5, 4, 3, 2, 1, 0]
assert mapping == expected, mapping
# A sweep across the first four visual positions addresses the logical range in
# reverse order. Decode the original units, never a visually reordered copy.
logical = sorted(mapping[:4])
assert logical == [14, 15, 16, 17]
selected = raw[2 * logical[0]:2 * (logical[-1] + 1)].decode("utf-16-le")
assert selected == "عالم", selected
assert [mapping[i] for i in range(5, 8)] == [10, 11, 12]  # Latin run
assert [mapping[i] for i in range(9, 12)] == [6, 7, 8]    # digits
print(f"{name}: RTL visual-to-logical map {mapping}; source UTF-16 [14,18) = {selected}")
print("Fixture oracle only: no glyph shaping, native screen, hit test, or drag was exercised.")
