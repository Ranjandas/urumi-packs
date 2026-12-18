#!/bin/sh
# Solves every lab question, so that `urumi pack test` can check the scenario.
set -eu
cd "$(dirname "$0")/.."
docker compose -p "$URUMI_OUTPUT_COMPOSE_PROJECT" -f infra/docker-compose.yaml exec -T workstation sh -eu <<'SOLVE'
printf 'path "apps/data/web" {\n  capabilities = ["read"]\n}\n' | bao policy write web-read -
bao token create -policy=web-read -ttl=1h -field=token > /workspace/web.token
bao auth enable userpass
bao write auth/userpass/users/alice password=wonderland policies=web-read
SOLVE
