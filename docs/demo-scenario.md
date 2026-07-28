# Demo Scenario

## Narrative

1. Start local infrastructure.
2. Seed tenant `acme-payments`.
3. Load healthy payment telemetry.
4. Inject deployment `v2.4.1`.
5. Raise payment error rate from approximately `1.0%` to `18.2%`.
6. Emit anomaly event.
7. Create incident and collect evidence.
8. Generate AI root-cause hypothesis.
9. Propose rollback in dry-run mode.
10. Approve with eligible approver.
11. Execute mock rollback and verify recovery.

