# ReviewSense Infrastructure

Docker-based local infrastructure and DevOps configuration for the ReviewSense platform.

## Included
- PostgreSQL and Redis using Docker Compose
- Development port overrides
- Starter Prometheus configuration
- Shell scripts for starting, stopping, and checking services
- GitHub Actions workflow placeholders

MinIO and Grafana directories are prepared for later configuration; they are not started by the current Compose files.

## Prerequisites
- Docker Engine
- Docker Compose v2
- Bash (for the helper scripts)

## Quick start
1. Copy `.env.example` to `.env`.
2. Change `POSTGRES_PASSWORD` in `.env`.
3. Run `./scripts/start.sh`.
4. Check services with `./scripts/health-check.sh`.
5. Stop services with `./scripts/stop.sh`.

Equivalent Compose command:

```bash
docker compose -f compose/docker-compose.yml -f compose/docker-compose.dev.yml up -d
```

## Local development ports
- PostgreSQL: `localhost:5432`
- Redis: `localhost:6379`

## Notes
- Persistent data is stored in Docker named volumes.
- `docker-compose.yml` defines the shared services; `docker-compose.dev.yml` exposes local development ports.
- Do not commit `.env` or production credentials.
- Add MinIO, Prometheus, and Grafana services only when needed to keep the development environment lightweight.
- The AI and data CI workflows are placeholders. Configure repository checkout, permissions, and actual test commands for your GitHub organization.
# ReviewSense-infrastructure
