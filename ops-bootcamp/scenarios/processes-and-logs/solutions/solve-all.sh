#!/bin/sh
# Solves every lab question, so that `urumi pack test` can check the scenario.
set -eu
cd "$(dirname "$0")/.."
docker compose -p "$URUMI_OUTPUT_COMPOSE_PROJECT" -f infra/docker-compose.yaml exec -T workstation sh -eu <<'SOLVE'
pkill log-spammer
grep -c '" 500 ' /workspace/access.log > /workspace/errors.txt
SOLVE
