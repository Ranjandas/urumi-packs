#!/bin/sh
# Sets up the lab: the provider settings, the page, and a bucket someone made by hand.
# It runs in the workstation container (docker profile) or on your computer (local profile).
set -eu
: "${WORKSPACE:?}" "${AWS_ENDPOINT_URL:?}"
site="$WORKSPACE/site"
mkdir -p "$site" "$HOME/.lab"

cat > "$site/providers.tf" <<'EOF'
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}

# The keys are placeholders. Every AWS call goes to the address in the
# AWS_ENDPOINT_URL environment variable: Gopherstack, the emulator in this lab.
provider "aws" {
  region     = "us-east-1"
  access_key = "test"
  secret_key = "test"

  skip_credentials_validation = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true
  s3_use_path_style           = true
}
EOF

cat > "$site/index.html" <<'EOF'
<!doctype html>
<title>Team site</title>
<h1>Welcome to the team site</h1>
EOF

get() {
  if command -v curl >/dev/null 2>&1; then curl -fsS "$1"; else wget -qO- "$1"; fi
}
put() {
  if command -v curl >/dev/null 2>&1; then
    curl -fsS -X PUT --data-binary "$2" "$AWS_ENDPOINT_URL$1" >/dev/null
  else
    hostport=${AWS_ENDPOINT_URL#http://}
    printf 'PUT %s HTTP/1.1\r\nHost: %s\r\nContent-Length: %s\r\nConnection: close\r\n\r\n%s' "$1" "$hostport" "${#2}" "$2" |
      nc "${hostport%:*}" "${hostport##*:}" | head -1 | grep -q ' 200 '
  fi
}

put /team-logs ''
put /team-logs/2026-12-01.log 'GET /index.html 200'
get "$AWS_ENDPOINT_URL/" | grep -o '<Name>team-logs</Name><CreationDate>[^<]*' > "$HOME/.lab/team-logs"
