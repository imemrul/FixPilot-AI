from __future__ import annotations

import hashlib
import json
from dataclasses import dataclass
from typing import Any


@dataclass(slots=True)
class AuditEntry:
    actor_id: str
    tenant_id: str
    action: str
    target: str
    trace_id: str
    payload: dict[str, Any]
    previous_hash: str

    def digest(self) -> str:
        encoded = json.dumps(
            {
                "actor_id": self.actor_id,
                "tenant_id": self.tenant_id,
                "action": self.action,
                "target": self.target,
                "trace_id": self.trace_id,
                "payload": self.payload,
                "previous_hash": self.previous_hash,
            },
            sort_keys=True,
            separators=(",", ":"),
        ).encode("utf-8")
        return hashlib.sha256(encoded).hexdigest()

