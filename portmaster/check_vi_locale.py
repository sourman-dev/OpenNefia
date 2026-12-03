#!/usr/bin/env python3
import os
import struct
import subprocess
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
CURATED_MODS = [
    "base",
    "extlibs",
    "plot",
    "tools",
    "elona_sys",
    "elona",
    "ui_console",
    "extra_config_options",
    "autoexplore",
    "autopickup",
    "damage_popups",
    "chat_bubbles",
    "simple_indicators",
]
FONT_PATH = os.path.join(ROOT, "src/data/font/vietnamese.ttf")


def load_cmap(font_path):
    with open(font_path, "rb") as f:
        data = f.read()
    num_tables = struct.unpack(">H", data[4:6])[0]
    cmap_off = None
    for i in range(num_tables):
        tag, _, off, _ = struct.unpack(">4sIII", data[12 + i * 16 : 28 + i * 16])
        if tag == b"cmap":
            cmap_off = off
            break
    if not cmap_off:
        return set()
    num_sub = struct.unpack(">H", data[cmap_off + 2 : cmap_off + 4])[0]
    cps = set()
    for i in range(num_sub):
        _, _, sub_off = struct.unpack(">HHI", data[cmap_off + 4 + i * 8 : cmap_off + 12 + i * 8])
        st = cmap_off + sub_off
        fmt = struct.unpack(">H", data[st : st + 2])[0]
        if fmt == 4:
            seg2 = struct.unpack(">H", data[st + 6 : st + 8])[0]
            seg = seg2 // 2
            ends = struct.unpack(f">{seg}H", data[st + 14 : st + 14 + seg2])
            starts = struct.unpack(f">{seg}H", data[st + 16 + seg2 : st + 16 + 2 * seg2])
            for s, e in zip(starts, ends):
                if s != 0xFFFF:
                    cps.update(range(s, e + 1))
        elif fmt == 12:
            ng = struct.unpack(">I", data[st + 12 : st + 16])[0]
            for g in range(ng):
                s, e, _ = struct.unpack(">III", data[st + 16 + g * 12 : st + 28 + g * 12])
                if s < 0x10000:
                    cps.update(range(s, min(e + 1, 0x10000)))
    return cps


def list_lua_files(folder):
    res = set()
    if not os.path.isdir(folder):
        return res
    for dirpath, _, filenames in os.walk(folder):
        for fn in filenames:
            if fn.endswith(".lua"):
                res.add(os.path.relpath(os.path.join(dirpath, fn), folder))
    return res


def main():
    if not os.path.isfile(FONT_PATH):
        print(f"ERROR: Missing Vietnamese font: {FONT_PATH}")
        sys.exit(1)

    cps = load_cmap(FONT_PATH)
    total_en_files = 0
    total_vi_files = 0
    total_en_lines = 0
    total_vi_lines = 0
    syntax_errors = []
    missing_glyphs = {}

    for mod in CURATED_MODS:
        en_dir = os.path.join(ROOT, "src/mod", mod, "locale/en")
        vi_dir = os.path.join(ROOT, "src/mod", mod, "locale/vi")
        en_files = list_lua_files(en_dir)
        vi_files = list_lua_files(vi_dir)

        if not en_files and not vi_files:
            continue

        en_lines = sum(sum(1 for _ in open(os.path.join(en_dir, f), encoding="utf-8", errors="ignore")) for f in en_files)
        vi_lines = sum(sum(1 for _ in open(os.path.join(vi_dir, f), encoding="utf-8", errors="ignore")) for f in vi_files)
        total_en_files += len(en_files)
        total_vi_files += len(vi_files)
        total_en_lines += en_lines
        total_vi_lines += vi_lines

        pct = (len(vi_files) / len(en_files) * 100) if en_files else 100.0
        print(f"[{mod:20s}] files: {len(vi_files):2d}/{len(en_files):2d} ({pct:5.1f}%)  lines: {vi_lines:5d}/{en_lines:5d}")

        for f in sorted(vi_files):
            full_path = os.path.join(vi_dir, f)
            p = subprocess.run(["luac", "-p", full_path], capture_output=True, text=True)
            if p.returncode != 0:
                syntax_errors.append((full_path, p.stderr.strip()))

            with open(full_path, encoding="utf-8") as fh:
                content = fh.read()
            for ch in content:
                if ord(ch) > 127 and ord(ch) not in cps and ch not in ("\u200b",):
                    missing_glyphs.setdefault(ch, set()).add(os.path.relpath(full_path, ROOT))

    print("-" * 64)
    total_pct = (total_vi_files / total_en_files * 100) if total_en_files else 0.0
    print(f"TOTAL: {total_vi_files}/{total_en_files} files ({total_pct:.1f}%), {total_vi_lines}/{total_en_lines} lines")

    if syntax_errors:
        print("\nSYNTAX ERRORS:")
        for path, err in syntax_errors:
            print(f"  {path}: {err}")
    if missing_glyphs:
        print("\nMISSING FONT GLYPHS:")
        for ch, files in sorted(missing_glyphs.items()):
            print(f"  '{ch}' (U+{ord(ch):04X}) in {', '.join(sorted(files))}")

    if syntax_errors or missing_glyphs:
        sys.exit(1)
    print("\nALL CHECKS PASSED (0 syntax errors, 0 missing font glyphs).")


if __name__ == "__main__":
    main()
