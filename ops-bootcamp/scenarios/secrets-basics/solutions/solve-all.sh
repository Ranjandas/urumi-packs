#!/bin/sh
# Solves every lab question, so that `urumi pack test` can check the scenario.
set -eu
cd "$(dirname "$0")/.."
docker compose -p "$URUMI_OUTPUT_COMPOSE_PROJECT" -f infra/docker-compose.yaml exec -T workstation sh -eu <<'SOLVE'
bao kv get -field=password secret/team/db > /workspace/db-password.txt
bao kv put secret/team/api token=abc123 >/dev/null
SOLVE
