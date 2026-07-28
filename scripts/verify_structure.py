from __future__ import annotations

from pathlib import Path


REQUIRED = [
    "README.md",
    "docs/adr/0001-platform-foundation.md",
    "docs/threat-model.md",
    "contracts/events/event-envelope.schema.json",
    "apps/analyzer-service/pyproject.toml",
]


def main() -> int:
    root = Path(__file__).resolve().parents[1]
    missing = [entry for entry in REQUIRED if not (root / entry).exists()]
    if missing:
        for entry in missing:
            print(f"missing: {entry}")
        return 1
    print("repository structure verified")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

