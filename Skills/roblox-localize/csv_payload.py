"""Turn a localization CSV into a javascript_tool snippet for the Creator Hub upload (hub.js).

  python -I csv_payload.py <game>/docs/loc/<Game>-source.csv <scratch>/payload.js

The snippet stores the CSV in the page's sessionStorage ('__loccsv', kept across reloads of that
tab) and returns { bytes, sha } for the text it stored. This script prints the file's own sha256
and byte count: paste the snippet into javascript_tool unchanged, then compare the two. They must
match before LocHub.upload() runs (a mismatch means the paste changed the text).
"""

import hashlib
import json
import sys
from pathlib import Path


def main() -> int:
    if len(sys.argv) != 3:
        print(__doc__.strip())
        return 2
    src, out = Path(sys.argv[1]), Path(sys.argv[2])
    raw = src.read_bytes()
    text = raw.decode("utf-8")
    if text.startswith("﻿"):
        print("error: the CSV starts with a BOM; export it without one", file=sys.stderr)
        return 1
    snippet = (
        f"const csv = {json.dumps(text, ensure_ascii=False)};\n"
        "sessionStorage.setItem('__loccsv', csv);\n"
        "const b = new TextEncoder().encode(csv);\n"
        "const h = await crypto.subtle.digest('SHA-256', b);\n"
        "({ bytes: b.length, sha: [...new Uint8Array(h)].map((x) => x.toString(16).padStart(2, '0')).join('') })\n"
    )
    out.write_text(snippet, encoding="utf-8", newline="\n")
    rows = max(0, text.count("\n") - 1)
    print(f"wrote {out}")
    print(f"bytes {len(raw)}  sha {hashlib.sha256(raw).hexdigest()}  (~{rows} entries)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
