#!/bin/sh
# Solves every lab question, so that `urumi pack test` can check the scenario.
set -eu
cd "$(dirname "$0")/.."
docker compose -p "$URUMI_OUTPUT_COMPOSE_PROJECT" -f infra/docker-compose.yaml exec -T workstation sh -eu <<'SOLVE'
bao secrets enable -path=apps kv-v2
bao kv put apps/web db_user=web db_password=first-pass
bao kv patch apps/web db_password=second-pass
SOLVE
