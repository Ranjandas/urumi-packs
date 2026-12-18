#!/bin/sh
# Solves every lab question, so that `urumi pack test` can check the scenario.
# In the docker profile the steps run in the workstation container; in the
# local profile they run here, in Urumi's sandbox.
set -eu
cd "$(dirname "$0")/.."
if [ -n "${URUMI_OUTPUT_COMPOSE_PROJECT:-}" ]; then
  docker compose -p "$URUMI_OUTPUT_COMPOSE_PROJECT" -f infra/docker-compose.yaml exec -T workstation sh -eu < solutions/solve.sh
else
  sh -eu solutions/solve.sh
fi
