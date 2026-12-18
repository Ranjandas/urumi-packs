#!/bin/sh
# Solves every lab question, so that `urumi pack test` can check the scenario.
set -eu
cd "$(dirname "$0")/.."
docker compose -p "$URUMI_OUTPUT_COMPOSE_PROJECT" -f infra/docker-compose.yaml exec -T workstation sh -eu <<'SOLVE'
cd /workspace/app
cat > main.tf <<'EOF'
variable "environment" {
  type    = string
  default = "dev"
}

resource "terraform_data" "app" {
  input = "app-${var.environment}"
}

output "app_name" {
  value = terraform_data.app.output
}
EOF
tofu init -input=false >/dev/null
tofu apply -auto-approve -input=false >/dev/null
tofu workspace new staging >/dev/null
tofu apply -auto-approve -input=false -var environment=staging >/dev/null
tofu workspace select default >/dev/null
SOLVE
