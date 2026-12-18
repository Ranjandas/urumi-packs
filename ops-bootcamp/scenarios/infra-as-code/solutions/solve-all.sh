#!/bin/sh
# Solves every lab question, so that `urumi pack test` can check the scenario.
set -eu
cd "$(dirname "$0")/.."
docker compose -p "$URUMI_OUTPUT_COMPOSE_PROJECT" -f infra/docker-compose.yaml exec -T workstation sh -eu <<'SOLVE'
cd /workspace/site
tofu init -input=false >/dev/null
tofu apply -auto-approve -input=false >/dev/null
sed -i 's/input = "v1"/input = "v2"/' main.tf
tofu apply -auto-approve -input=false >/dev/null
SOLVE
