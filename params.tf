resource "aws_ssm_parameter" "api" {
  name  = "/recorder/api/env"
  type  = "SecureString"
  value = <<EOF
APP_NAME=${var.app_name}
APP_PORT=${var.app_port}
LOG_LEVEL=${var.log_level}
SENTRY_DSN=${var.sentry_dsn}
TIMEZONE=${var.timezone}
API_HOST=${var.api_host}
REPORTS_BUCKET=${var.reports_bucket}
EOF
}

resource "aws_ssm_parameter" "admin" {
  name  = "/recorder/admin/env"
  type  = "SecureString"
  value = <<EOF
APP_NAME=${var.app_name}
APP_PORT=${var.app_port}
LOG_LEVEL=${var.log_level}
SENTRY_DSN=${var.sentry_dsn}
TIMEZONE=${var.timezone}
API_HOST=${var.api_host}
POSTGRES_SQL=${var.postgres_sql}
REDIS_URL=${var.redis_url}
REPORTS_BUCKET=${var.reports_bucket}
EOF
}
