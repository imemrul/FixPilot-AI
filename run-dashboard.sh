#!/usr/bin/env bash
set -euo pipefail

HOST="${HOST:-127.0.0.1}"
PORT="${PORT:-3200}"

if ! command -v python3 >/dev/null 2>&1; then
  echo "python3 is required to run the dashboard."
  exit 1
fi

echo "FixPilot AI dashboard starting on http://${HOST}:${PORT}"
echo "Press Ctrl+C to stop."

HOST="${HOST}" PORT="${PORT}" python3 - <<'PY'
from __future__ import annotations

import json
import os
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer


HOST = os.environ["HOST"]
PORT = int(os.environ["PORT"])


HTML = """<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>FixPilot AI Command Center</title>
  <style>
    :root {
      --bg: #07111f;
      --bg-elevated: #0d1728;
      --glass: rgba(17, 27, 45, 0.8);
      --grid: rgba(53, 207, 255, 0.08);
      --line: rgba(108, 165, 255, 0.22);
      --line-strong: rgba(53, 207, 255, 0.48);
      --text: #ebf2ff;
      --muted: #93a8cb;
      --cyan: #35cfff;
      --violet: #7a7cff;
      --green: #29d391;
      --amber: #ffbe55;
      --red: #ff5d73;
      --shadow: 0 30px 80px rgba(3, 9, 19, 0.46);
      --radius: 18px;
    }
    * { box-sizing: border-box; }
    html, body { margin: 0; min-height: 100%; font-family: Manrope, "Segoe UI", sans-serif; background:
      radial-gradient(circle at top right, rgba(122, 124, 255, 0.18), transparent 28%),
      radial-gradient(circle at top left, rgba(53, 207, 255, 0.12), transparent 24%),
      linear-gradient(180deg, #07111f 0%, #081323 45%, #060d18 100%);
      color: var(--text); }
    body::before {
      content: "";
      position: fixed;
      inset: 0;
      background-image:
        linear-gradient(var(--grid) 1px, transparent 1px),
        linear-gradient(90deg, var(--grid) 1px, transparent 1px);
      background-size: 32px 32px;
      pointer-events: none;
      mask-image: linear-gradient(180deg, rgba(0,0,0,0.55), transparent 92%);
    }
    .shell { max-width: 1440px; margin: 0 auto; padding: 28px; }
    .topbar { display: flex; justify-content: space-between; align-items: center; gap: 16px; margin-bottom: 24px; }
    .brand { display: flex; align-items: center; gap: 14px; }
    .sigil {
      width: 46px; height: 46px; border-radius: 14px;
      background: linear-gradient(145deg, rgba(53,207,255,0.2), rgba(122,124,255,0.18));
      border: 1px solid var(--line-strong);
      box-shadow: inset 0 0 24px rgba(53,207,255,0.16), var(--shadow);
      display: grid; place-items: center; font-weight: 800; color: var(--cyan);
    }
    .brand h1 { margin: 0; font-size: 20px; letter-spacing: 0.02em; }
    .brand p, .meta, .small { margin: 0; color: var(--muted); }
    .badge {
      display: inline-flex; align-items: center; gap: 8px;
      padding: 10px 14px; border-radius: 999px;
      background: rgba(255,255,255,0.03); border: 1px solid var(--line);
    }
    .dot { width: 9px; height: 9px; border-radius: 50%; background: var(--red); box-shadow: 0 0 14px rgba(255,93,115,0.6); }
    .hero {
      background: linear-gradient(135deg, rgba(9, 18, 34, 0.96), rgba(14, 24, 42, 0.84));
      border: 1px solid var(--line);
      border-radius: 28px;
      padding: 28px;
      box-shadow: var(--shadow);
      position: relative;
      overflow: hidden;
    }
    .hero::after {
      content: "";
      position: absolute; inset: auto -12% -36% auto; width: 360px; height: 360px;
      background: radial-gradient(circle, rgba(53,207,255,0.18), transparent 62%);
      pointer-events: none;
    }
    .eyebrow { color: var(--cyan); text-transform: uppercase; letter-spacing: 0.14em; font-size: 12px; }
    .hero h2 { font-size: clamp(32px, 5vw, 54px); line-height: 1.04; margin: 10px 0 14px; max-width: 980px; }
    .hero p { color: #c2d1ee; max-width: 880px; font-size: 16px; }
    .hero-grid { display: grid; grid-template-columns: 2fr 1fr; gap: 18px; margin-top: 26px; }
    .card, .metric, .panel {
      background: var(--glass);
      border: 1px solid var(--line);
      border-radius: var(--radius);
      backdrop-filter: blur(14px);
    }
    .metric-grid, .panel-grid { display: grid; gap: 18px; margin-top: 22px; }
    .metric-grid { grid-template-columns: repeat(4, minmax(0, 1fr)); }
    .metric { padding: 18px; }
    .metric .label { color: var(--muted); font-size: 13px; margin-bottom: 10px; }
    .metric .value { font-size: 30px; font-weight: 700; }
    .metric .trend { margin-top: 10px; font-size: 13px; color: var(--muted); }
    .panel-grid { grid-template-columns: 1.35fr 1fr; }
    .panel { padding: 22px; }
    .panel h3 { margin: 0 0 16px; font-size: 18px; }
    .timeline-item, .hypothesis, .status-row, .approval-row {
      display: flex; gap: 14px; align-items: flex-start; padding: 14px 0;
      border-top: 1px solid rgba(255,255,255,0.06);
    }
    .timeline-item:first-of-type, .hypothesis:first-of-type, .status-row:first-of-type, .approval-row:first-of-type { border-top: 0; padding-top: 0; }
    .timeline-mark, .risk {
      flex: 0 0 auto; width: 11px; height: 11px; margin-top: 6px; border-radius: 50%;
      background: var(--cyan); box-shadow: 0 0 12px rgba(53,207,255,0.7);
    }
    .risk.amber { background: var(--amber); box-shadow: 0 0 12px rgba(255,190,85,0.65); }
    .risk.red { background: var(--red); box-shadow: 0 0 12px rgba(255,93,115,0.65); }
    .mono { font-family: "IBM Plex Mono", "SFMono-Regular", monospace; }
    .pill {
      display: inline-flex; align-items: center; gap: 8px; border-radius: 999px;
      padding: 7px 12px; border: 1px solid var(--line); color: var(--text);
      background: rgba(255,255,255,0.03); font-size: 12px;
    }
    .pill.red { border-color: rgba(255,93,115,0.42); color: #ffd2d9; background: rgba(255,93,115,0.08); }
    .pill.green { border-color: rgba(41,211,145,0.42); color: #d1f8e7; background: rgba(41,211,145,0.08); }
    .pill.violet { border-color: rgba(122,124,255,0.42); color: #d8d8ff; background: rgba(122,124,255,0.08); }
    .stack { display: grid; gap: 12px; }
    .approval {
      display: grid; gap: 16px;
      background: linear-gradient(135deg, rgba(255, 93, 115, 0.08), rgba(122, 124, 255, 0.08));
      border: 1px solid rgba(255, 93, 115, 0.24);
      border-radius: 20px;
      padding: 20px;
    }
    .approval strong { font-size: 18px; }
    .actions { display: flex; gap: 12px; flex-wrap: wrap; }
    .btn {
      display: inline-flex; align-items: center; justify-content: center; border-radius: 14px;
      padding: 12px 16px; font-weight: 700; border: 1px solid transparent;
      text-decoration: none; color: inherit;
    }
    .btn.primary { background: linear-gradient(135deg, rgba(53,207,255,0.22), rgba(53,207,255,0.1)); border-color: var(--line-strong); }
    .btn.danger { background: rgba(255,93,115,0.12); border-color: rgba(255,93,115,0.4); color: #ffd8de; }
    .footer { margin-top: 22px; color: var(--muted); font-size: 13px; }
    @media (max-width: 1100px) {
      .hero-grid, .panel-grid, .metric-grid { grid-template-columns: 1fr 1fr; }
    }
    @media (max-width: 760px) {
      .shell { padding: 18px; }
      .topbar { flex-direction: column; align-items: flex-start; }
      .hero-grid, .panel-grid, .metric-grid { grid-template-columns: 1fr; }
      .hero h2 { font-size: 34px; }
    }
  </style>
</head>
<body>
  <div class="shell">
    <div class="topbar">
      <div class="brand">
        <div class="sigil">FP</div>
        <div>
          <h1>FixPilot AI</h1>
          <p>AI-Powered Production Incident Response Platform</p>
        </div>
      </div>
      <div class="badge">
        <span class="dot"></span>
        <span>Critical incident active · Production</span>
      </div>
    </div>

    <section class="hero">
      <div class="eyebrow">Live Incident Command Center</div>
      <h2>Payment API errors increased from 1.0% to 18.2% within six minutes of deployment <span class="mono">v2.4.1</span>.</h2>
      <p>
        FixPilot AI correlated release history, service telemetry, log anomalies, and trace failures to produce an evidence-driven hypothesis.
        Human approval is still required before any remediation is executed.
      </p>
      <div class="hero-grid">
        <div class="card" style="padding:20px;">
          <div class="stack">
            <div class="pill red">Severity · Critical</div>
            <div><strong>Impact</strong><br><span class="small">Payment checkouts are failing for production traffic in <span class="mono">us-east-1</span>.</span></div>
            <div><strong>Likely cause</strong><br><span class="small">Behavior changed after deployment <span class="mono">v2.4.1</span>; stack traces indicate a schema-handling mismatch on the payment write path.</span></div>
            <div><strong>Recommendation</strong><br><span class="small">Perform a dry-run rollback assessment, require two-person approval, then execute the mock rollback if post-checks pass.</span></div>
          </div>
        </div>
        <div class="card" style="padding:20px;">
          <div class="stack">
            <div class="small">AI Confidence</div>
            <div style="font-size:38px;font-weight:800;color:var(--violet);">87%</div>
            <div class="small">Supporting evidence: deployment timing, error-rate jump, trace failures, payment 500 logs</div>
            <div class="pill violet">Prompt · phase1.mock.v1</div>
          </div>
        </div>
      </div>
    </section>

    <section class="metric-grid">
      <div class="metric">
        <div class="label">Active incidents</div>
        <div class="value">03</div>
        <div class="trend">1 critical · 2 high</div>
      </div>
      <div class="metric">
        <div class="label">Error rate</div>
        <div class="value" style="color:var(--red);">18.2%</div>
        <div class="trend">Baseline 1.0%</div>
      </div>
      <div class="metric">
        <div class="label">Pending approvals</div>
        <div class="value">01</div>
        <div class="trend">Two-person policy enforced</div>
      </div>
      <div class="metric">
        <div class="label">Notification delivery</div>
        <div class="value" style="color:var(--green);">100%</div>
        <div class="trend">Slack and email delivered</div>
      </div>
    </section>

    <section class="panel-grid">
      <div class="panel">
        <h3>Incident Timeline</h3>
        <div class="timeline-item"><span class="timeline-mark"></span><div><strong>Telemetry anomaly detected</strong><div class="small mono">00:06 after deployment</div></div></div>
        <div class="timeline-item"><span class="timeline-mark"></span><div><strong>Incident created</strong><div class="small mono">incident_01J7FPAYMENTCRIT</div></div></div>
        <div class="timeline-item"><span class="timeline-mark"></span><div><strong>Evidence package completed</strong><div class="small">Logs, metrics, traces, deployment metadata collected</div></div></div>
        <div class="timeline-item"><span class="timeline-mark"></span><div><strong>AI analysis completed</strong><div class="small">Structured response validated and audit hash recorded</div></div></div>
        <div class="timeline-item"><span class="risk amber"></span><div><strong>Approval requested</strong><div class="small">Awaiting authorized human approval before rollback</div></div></div>
      </div>
      <div class="panel">
        <h3>Service Health</h3>
        <div class="status-row"><div><strong>payment-api</strong><div class="small mono">production / us-east-1</div></div><div style="margin-left:auto;" class="pill red">critical</div></div>
        <div class="status-row"><div><strong>checkout-web</strong><div class="small mono">dependent traffic degraded</div></div><div style="margin-left:auto;" class="pill">warning</div></div>
        <div class="status-row"><div><strong>fraud-provider</strong><div class="small mono">latency stable</div></div><div style="margin-left:auto;" class="pill green">healthy</div></div>
        <div class="status-row"><div><strong>queue-workers</strong><div class="small mono">normal throughput</div></div><div style="margin-left:auto;" class="pill green">healthy</div></div>
      </div>
    </section>

    <section class="panel-grid">
      <div class="panel">
        <h3>AI Root-Cause Analysis</h3>
        <div class="hypothesis">
          <span class="risk red"></span>
          <div>
            <strong>Hypothesis</strong>
            <div class="small">Deployment <span class="mono">v2.4.1</span> introduced a payment write-path incompatibility, causing 500 responses on <span class="mono">POST /payments</span>.</div>
          </div>
        </div>
        <div class="hypothesis">
          <span class="risk"></span>
          <div>
            <strong>Supporting evidence</strong>
            <div class="small">Error spike starts within six minutes of deployment. Trace samples converge on the same handler. Database saturation is absent.</div>
          </div>
        </div>
        <div class="hypothesis">
          <span class="risk amber"></span>
          <div>
            <strong>Alternative hypothesis</strong>
            <div class="small">Third-party fraud scoring latency may amplify request failures, but current evidence weight is lower.</div>
          </div>
        </div>
      </div>
      <div class="panel">
        <h3>Approval Workflow</h3>
        <div class="approval">
          <strong>Rollback proposed: <span class="mono">payment-api v2.4.1 → v2.4.0</span></strong>
          <div class="small">Risk classification: critical · Requires 2 approvers · Expires in 15 minutes</div>
          <div class="approval-row"><div><strong>Preconditions</strong><div class="small">Dry-run eligibility check, deployment lock, post-action verification plan</div></div></div>
          <div class="approval-row"><div><strong>Safety warning</strong><div class="small">The same user cannot propose and approve this critical remediation without an explicit emergency policy.</div></div></div>
          <div class="actions">
            <a class="btn primary" href="/api/demo">View JSON incident payload</a>
            <a class="btn danger" href="#" onclick="return false;">Approval required</a>
          </div>
        </div>
      </div>
    </section>

    <div class="footer">
      Local demo dashboard for FixPilot AI. Use <span class="mono">npm run verify</span> and <span class="mono">npm run demo</span> for the current validated repository workflows.
    </div>
  </div>
</body>
</html>
"""


API_PAYLOAD = {
    "incident_id": "incident_01J7FPAYMENTCRIT",
    "tenant_id": "tenant-acme",
    "severity": "critical",
    "status": "awaiting_approval",
    "affected_service": "payment-api",
    "affected_endpoints": ["POST /payments"],
    "deployment_version": "v2.4.1",
    "confidence_score": 0.87,
    "recommended_action": "dry-run rollback to v2.4.0",
    "approval_required": True,
}


class Handler(BaseHTTPRequestHandler):
    def _send(self, body: bytes, content_type: str, status: int = 200) -> None:
        self.send_response(status)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def do_GET(self) -> None:
        if self.path in ("/", "/index.html"):
            self._send(HTML.encode("utf-8"), "text/html; charset=utf-8")
            return
        if self.path == "/api/demo":
            self._send(json.dumps(API_PAYLOAD, indent=2).encode("utf-8"), "application/json; charset=utf-8")
            return
        self._send(b"Not Found", "text/plain; charset=utf-8", status=404)

    def log_message(self, fmt: str, *args: object) -> None:
        print(f"[dashboard] {self.address_string()} - {fmt % args}")


ThreadingHTTPServer((HOST, PORT), Handler).serve_forever()
PY

