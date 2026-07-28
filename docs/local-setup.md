# Local Setup

## Required toolchains

- Node.js 22+
- npm 10+
- PHP 8.3+
- Composer 2+
- Python 3.12+
- Docker Engine with Compose
- GNU Make

## Bootstrap

```bash
make bootstrap
docker compose up -d
make verify
```

## Local hostnames

Add these entries to your hosts file so the project uses its own local domain instead of generic localhost names:

```text
127.0.0.1 fixpilot-ai.test
127.0.0.1 api.fixpilot-ai.test
127.0.0.1 grafana.fixpilot-ai.test
127.0.0.1 rabbitmq.fixpilot-ai.test
127.0.0.1 jaeger.fixpilot-ai.test
```

On WSL/Ubuntu edit `/etc/hosts`. On Windows edit `C:\Windows\System32\drivers\etc\hosts`.

## Demo sequence

```bash
python3 scripts/demo_data.py
python3 scripts/demo_scenario.py
```
