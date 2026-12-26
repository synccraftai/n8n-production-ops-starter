#!/usr/bin/env python3
"""Validate both starter n8n workflow JSONs (active=false, graph integrity, JS syntax)."""

from __future__ import annotations

import json
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent
WF_DIR = ROOT / "workflows"


def main() -> int:
    files = sorted(WF_DIR.glob("*.json"))
    assert len(files) == 2, f"Expected 2 starter JSONs, got {len(files)}"
    for wf in files:
        data = json.loads(wf.read_text(encoding="utf-8"))
        assert data.get("active") is False, f"{wf.name} must be inactive"
        names = {n["name"] for n in data["nodes"]}
        for src, pm in data["connections"].items():
            assert src in names
            for branches in pm.values():
                for targets in branches:
                    for t in targets:
                        assert t["node"] in names
        for n in data["nodes"]:
            if n["type"] == "n8n-nodes-base.code":
                with tempfile.NamedTemporaryFile("w", suffix=".js", encoding="utf-8", delete=False) as tf:
                    tf.write("async function __chk__($input, $env, $) {\n" + n["parameters"]["jsCode"] + "\n}\n")
                    tp = tf.name
                try:
                    p = subprocess.run(["node", "--check", tp], capture_output=True, text=True)
                    assert p.returncode == 0, p.stderr
                finally:
                    Path(tp).unlink(missing_ok=True)
        print(f"PASS {wf.name}: active=false, {len(names)} nodes")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
