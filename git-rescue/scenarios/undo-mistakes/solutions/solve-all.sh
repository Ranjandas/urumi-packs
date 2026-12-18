#!/bin/sh
# Solves every lab question, so that `urumi pack test` can check the scenario.
set -eu
cd "$(dirname "$0")/.."
docker compose -p "$URUMI_OUTPUT_COMPOSE_PROJECT" -f infra/docker-compose.yaml exec -T workstation sh -eu <<'SOLVE'
cd /workspace/shop
git checkout -q main
git revert --no-edit "$(git log --format='%H %s' | grep ' Change prices$' | cut -d' ' -f1)" >/dev/null
git push -q origin main
git checkout -q feature/config
git rm -q --cached secrets.env
echo secrets.env > .gitignore
git add .gitignore
git commit -q --amend --no-edit
SOLVE
