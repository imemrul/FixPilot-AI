# RBAC Matrix

| Capability | Owner | Admin | Incident Commander | Responder | Approver | Viewer | Auditor |
|---|---|---|---|---|---|---|---|
| Manage tenant settings | yes | yes | no | no | no | no | no |
| Manage users and memberships | yes | yes | no | no | no | no | read only |
| View incidents | yes | yes | yes | yes | yes | yes | yes |
| Acknowledge incidents | yes | yes | yes | yes | no | no | no |
| Add evidence notes | yes | yes | yes | yes | no | no | no |
| Request AI analysis | yes | yes | yes | yes | no | no | no |
| Propose remediation | yes | yes | yes | yes | no | no | no |
| Approve critical remediation | yes | limited | no | no | yes | no | no |
| Execute mock remediation | no direct, policy controlled | no direct | no direct | no direct | no direct | no | no |
| View audit history | yes | yes | yes | yes | yes | yes | yes |
| Export audit records | yes | limited | no | no | no | no | yes |

