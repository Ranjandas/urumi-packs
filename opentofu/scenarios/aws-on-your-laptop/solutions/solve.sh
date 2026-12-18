# The steps that solve the lab. solve-all.sh runs them in either profile.
cd "$WORKSPACE/site"
cat > main.tf <<'EOF'
resource "aws_s3_bucket" "site" {
  bucket = "team-site"
}

resource "aws_s3_bucket_versioning" "site" {
  bucket = aws_s3_bucket.site.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_object" "index" {
  bucket = aws_s3_bucket.site.id
  key    = "index.html"
  source = "index.html"
  etag   = filemd5("index.html")
}

output "bucket_name" {
  value = aws_s3_bucket.site.bucket
}

import {
  to = aws_s3_bucket.logs
  id = "team-logs"
}

resource "aws_s3_bucket" "logs" {
  bucket = "team-logs"
}
EOF
tofu init -input=false >/dev/null
tofu apply -auto-approve -input=false >/dev/null
