#!/bin/sh
# Solves every lab question, so that `urumi pack test` can check the scenario.
set -eu
cd "$(dirname "$0")/.."
docker compose -p "$URUMI_OUTPUT_COMPOSE_PROJECT" -f infra/docker-compose.yaml exec -T workstation sh -eu <<'SOLVE'
cd /workspace/infra
cat > main.tf <<'EOF'
resource "terraform_data" "frontend" {
  input = "web-v1"
}

moved {
  from = terraform_data.web
  to   = terraform_data.frontend
}

removed {
  from = terraform_data.db

  lifecycle {
    destroy = false
  }
}

output "web" {
  value = terraform_data.frontend.output
}
EOF
tofu apply -auto-approve -input=false >/dev/null
SOLVE
