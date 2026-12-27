#!/usr/bin/env python3
"""Inventory candidate PDK files without assuming model/runset identifiers."""
from pathlib import Path
import argparse

PATTERNS = ("*.lib", "*.spice", "*.spi", "*.corner", "*.sym", "*.tcl", "*.lydrc", "*.drc")

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--pdk-root", required=True)
    parser.add_argument("--variant", default="ihp-sg13g2")
    args = parser.parse_args()
    root = Path(args.pdk_root).expanduser().resolve()
    if not root.is_dir():
        raise SystemExit(f"PDK root does not exist: {root}")
    print(f"PDK root: {root}")
    print(f"Requested variant label: {args.variant}")
    hits = set()
    for pattern in PATTERNS:
        hits.update(root.rglob(pattern))
    for path in sorted(hits):
        print(path.relative_to(root))
    if not hits:
        print("No candidate files found. Check PDK_ROOT and installation.")
    print("\nInventory only: inspect PDK docs before selecting a file or model name.")

if __name__ == "__main__":
    main()
