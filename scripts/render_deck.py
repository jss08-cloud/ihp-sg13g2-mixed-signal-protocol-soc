#!/usr/bin/env python3
"""Render parameterised SPICE templates with local PDK and bias values."""
from pathlib import Path
import argparse

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("template")
    ap.add_argument("output")
    ap.add_argument("--pdk-root", required=True)
    ap.add_argument("--vbn")
    ap.add_argument("--vbp")
    args = ap.parse_args()
    src = Path(args.template).read_text()
    replacements = {"@PDK_ROOT@": str(Path(args.pdk_root).expanduser().resolve())}
    if args.vbn is not None:
        replacements["@VBN_VALUE@"] = args.vbn
    if args.vbp is not None:
        replacements["@VBP_VALUE@"] = args.vbp
    for old, new in replacements.items():
        src = src.replace(old, new)
    unresolved = [token for token in ("@PDK_ROOT@", "@VBN_VALUE@", "@VBP_VALUE@") if token in src]
    if unresolved:
        raise SystemExit("Unresolved template tokens: " + ", ".join(unresolved))
    out = Path(args.output)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(src)
    print(f"Wrote {out}")

if __name__ == "__main__":
    main()
