#!/usr/bin/env python3
"""Converts card SVGs in cards/ to hardware-accelerated QML shapes in shapes/.

Requires the svgtoqml tool from Qt 6.5+. Run once after setup.py, or
re-run if you update the card SVGs or want to regenerate with different options.

Usage:
    python3 scripts/convert_svgs.py
"""
import os, shutil, subprocess, sys

PROJECT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CARDS_DIR   = os.path.join(PROJECT_DIR, "cards")
SHAPES_DIR  = os.path.join(PROJECT_DIR, "shapes")

# Locate svgtoqml: check PATH first, then common Qt install locations.
SVGTOQML = (
    shutil.which("svgtoqml")
    or os.path.expanduser("~/Code/qt6-6.12-macOS/qtbase/bin/svgtoqml")
)

if not os.path.exists(SVGTOQML):
    print("ERROR: svgtoqml not found.")
    print("  Add the Qt bin directory to PATH, or edit SVGTOQML in this script.")
    sys.exit(1)

os.makedirs(SHAPES_DIR, exist_ok=True)

converted, failed = 0, []

svgs = sorted(f for f in os.listdir(CARDS_DIR) if f.endswith(".svg"))
print(f"Converting {len(svgs)} SVGs with {SVGTOQML} ...")

for fname in svgs:
    name = fname[:-4]
    src  = os.path.join(CARDS_DIR, fname)
    dst  = os.path.join(SHAPES_DIR, f"{name}.qml")

    result = subprocess.run(
        [SVGTOQML, "--curve-renderer", "--asynchronous-shapes",
         "--optimize-paths", src, dst],
        capture_output=True, text=True
    )
    if result.returncode == 0:
        converted += 1
        print(f"  {fname:12s} → shapes/{name}.qml")
    else:
        failed.append(fname)
        print(f"  FAILED {fname}: {result.stderr.strip()}")

print(f"\nDone: {converted} converted, {len(failed)} failed.")
if failed:
    print("Failed:", ", ".join(failed))
    sys.exit(1)
