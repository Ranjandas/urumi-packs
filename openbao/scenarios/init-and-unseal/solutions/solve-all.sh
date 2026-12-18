#!/bin/sh
# Solves every lab question, so that `urumi pack test` can check the scenario.
set -eu
cd "$(dirname "$0")/.."
docker compose -p "$URUMI_OUTPUT_COMPOSE_PROJECT" -f infra/docker-compose.yaml exec -T workstation sh -eu <<'SOLVE'
bao operator init -key-shares=3 -key-threshold=2 > /workspace/init.txt
for i in 1 2; do
  bao operator unseal "$(sed -n "s/^Unseal Key $i: //p" /workspace/init.txt)" >/dev/null
done
BAO_TOKEN=$(sed -n 's/^Initial Root Token: //p' /workspace/init.txt) bao secrets enable -path=team kv-v2
SOLVE
