#!/bin/sh
# Solves every lab question, so that `urumi pack test` can check the scenario.
set -eu
cd "$(dirname "$0")/.."
docker compose -p "$URUMI_OUTPUT_COMPOSE_PROJECT" -f infra/docker-compose.yaml exec -T workstation sh -eu <<'SOLVE'
cd /workspace/shop
cart=$(git log -g --format='%H %s' | grep ' Cart totals$' | head -n 1 | cut -d' ' -f1)
git branch feature/cart "$cart"
checkout=$(git log -g --format='%H %s' | grep ' Add checkout page$' | head -n 1 | cut -d' ' -f1)
git checkout -q main
git reset -q --hard "$checkout"
SOLVE
