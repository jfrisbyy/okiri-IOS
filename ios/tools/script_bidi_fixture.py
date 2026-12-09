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

def rtl_mapping(source):
    raw = source.encode("utf-16-le")
    length = len(raw) // 2
    units = (ctypes.c_uint16 * length).from_buffer_copy(raw)
    result = (ctypes.c_int32 * length)()
    error = ctypes.c_int32(0)
    paragraph = open_bidi()
    if not paragraph:
        raise SystemExit("ICU could not allocate bidi paragraph")
    try:
        # Level 1 explicitly selects an RTL paragraph.
        set_para(paragraph, units, length, 1, None, ctypes.byref(error))
        visual_map(paragraph, result, ctypes.byref(error))
        if error.value > 0:
            raise SystemExit(f"ICU bidi failed: UErrorCode {error.value}")
        return raw, list(result)
    finally:
        close_bidi(paragraph)


def verify_both_sweeps(raw, mapping, start, end):
    # The word occupies the four leftmost visual positions in both fixtures.
    visual_indices = range(4)
    for sweep in (visual_indices, reversed(visual_indices)):
        logical = sorted(mapping[i] for i in sweep)
        assert logical == list(range(start, end)), logical
        selected = raw[2 * logical[0]:2 * (logical[-1] + 1)]
        assert selected == "عالم".encode("utf-16-le"), selected


source = "مرحبا 123 ABC عالم"
raw, mapping = rtl_mapping(source)
expected = [17, 16, 15, 14, 13, 10, 11, 12, 9, 6, 7, 8, 5, 4, 3, 2, 1, 0]
assert mapping == expected, mapping
assert [mapping[i] for i in range(5, 8)] == [10, 11, 12]  # Latin run
assert [mapping[i] for i in range(9, 12)] == [6, 7, 8]    # digits
verify_both_sweeps(raw, mapping, 14, 18)

source_with_nbsp = "e\u0301😀 مرحبا\u00a0123 ABC عالم"
raw, mapping = rtl_mapping(source_with_nbsp)
assert mapping[:4] == [22, 21, 20, 19]
assert mapping[5:8] == [15, 16, 17]  # Latin run
assert mapping[9:12] == [11, 12, 13]  # digits
verify_both_sweeps(raw, mapping, 19, 23)

print(f"{name}: forward and reverse visual sweeps recover the original UTF-16 [14,18) and [19,23).")
print("Fixture oracle only: no glyph shaping, native screen, hit test, or drag was exercised.")
