from __future__ import annotations

import json
from pathlib import Path


def build_demo() -> dict[str, object]:
    return {
        "tenant": {"id": "tenant-acme", "slug": "acme-payments", "name": "Acme Payments"},
        "users": [
            {"id": "user-owner", "role": "owner"},
            {"id": "user-commander", "role": "incident_commander"},
            {"id": "user-approver", "role": "approver"},
        ],
        "deployment": {"service": "payment-api", "version": "v2.4.1", "environment": "production"},
    }


def main() -> int:
    root = Path(__file__).resolve().parents[1]
    out = root / "tests" / "demo-data.json"
    out.write_text(json.dumps(build_demo(), indent=2), encoding="utf-8")
    print(f"wrote {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

