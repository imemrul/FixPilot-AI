# Dashboard Runner

Run the local FixPilot AI dashboard with one command:

```bash
bash ./run-dashboard.sh
```

Optional custom port:

```bash
PORT=3300 bash ./run-dashboard.sh
```

Then open:

```text
http://127.0.0.1:3200
```

If you added hosts-file entries, you can also use:

```text
http://fixpilot-ai.test:3200
```

This runner serves a self-contained local dashboard demo and a sample JSON endpoint at `/api/demo`.

