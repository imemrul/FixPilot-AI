# How To Run and Use FixPilot AI

This guide explains the simplest way to run and use the project as it exists right now.

## What Works Right Now

The repository currently supports:

- local infrastructure with Docker
- verification scripts
- a mock incident-response demo

The repository does not yet provide a complete browser dashboard or full backend application startup flow. You can run the platform demo and verification checks, but not the finished product UI yet.

## Step 1: Open the Project Folder

```bash
cd /home/imemrul/projects/FixPilot-AI
```

## Step 2: Start Local Services

Run:

```bash
docker compose up -d
```

This starts the local infrastructure containers such as PostgreSQL, RabbitMQ, Grafana, Prometheus, Jaeger, OpenSearch, and Redis.

If Redis fails because port `6379` is already being used by another app, either stop the other Redis service or change the Redis port in `docker-compose.yml`.

Example change:

```yaml
  redis:
    image: redis:7-alpine
    ports:
      - "6380:6379"
```

Then run:

```bash
docker compose up -d
```

## Step 3: Verify the Repository

Run:

```bash
npm run verify
```

This command checks:

- repository structure
- demo data generation
- repository verification rules
- Python tests

If the command ends with `OK`, the repository is working correctly.

## Step 4: Run the Demo

Run:

```bash
npm run demo
```

Expected output:

```text
1. Telemetry received
2. Anomaly detected for payment-api error rate
3. Incident created
4. Evidence collected
5. Analysis completed with prompt phase1.mock.v1
6. Remediation proposed: dry-run rollback
7. Awaiting human approval
```

This is the current working demo flow for FixPilot AI.

## Step 5: Run the Local Dashboard

Run:

```bash
bash ./run-dashboard.sh
```

Or:

```bash
npm run dashboard
```

Then open this in your browser:

```text
http://127.0.0.1:3200
```

If you already mapped local hosts, you can also open:

```text
http://fixpilot-ai.test:3200
```

The dashboard includes a local sample JSON endpoint at:

```text
http://127.0.0.1:3200/api/demo
```

## Step 6: See Running Services

Run:

```bash
docker compose ps
```

Useful local URLs from the current Docker setup:

- Grafana: `http://localhost:3001`
- RabbitMQ UI: `http://localhost:15672`
- Jaeger: `http://localhost:16686`
- Prometheus: `http://localhost:9090`

These are infrastructure tools. The main FixPilot dashboard is not fully implemented as a runnable browser app yet.

## Step 7: How To Stop Everything

Run:

```bash
docker compose down
```

## What You Can Use This For Right Now

You can currently use this repository for:

- starting the supporting infrastructure
- validating the repository
- running the incident demo flow

You cannot yet use it for:

- signing in to a real app
- opening a finished FixPilot dashboard
- managing incidents through a production-ready UI

## Main Commands

```bash
cd /home/imemrul/projects/FixPilot-AI
docker compose up -d
npm run verify
npm run demo
bash ./run-dashboard.sh
docker compose ps
docker compose down
```
