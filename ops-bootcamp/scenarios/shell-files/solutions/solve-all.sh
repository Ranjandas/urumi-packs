#!/bin/sh
# Solves every lab question, so that `urumi pack test` can check the scenario.
set -eu
cd "$(dirname "$0")/.."
docker compose -p "$URUMI_OUTPUT_COMPOSE_PROJECT" -f infra/docker-compose.yaml exec -T workstation sh -eu <<'SOLVE'
chmod +x /workspace/bin/deploy.sh
/workspace/bin/deploy.sh
chmod 600 /workspace/app/app.conf
cp "$(grep -rl ERROR /workspace/logs)" /workspace/found.log
SOLVE
