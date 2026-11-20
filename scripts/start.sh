#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
docker compose -f compose/docker-compose.yml -f compose/docker-compose.dev.yml up -d
