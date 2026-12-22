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
NEW_RELIC_LICENSE_KEY=${var.new_relic_license_key}
NEW_RELIC_MONITOR_MODE=${var.new_relic_monitor_mode}
POSTGRES_SQL=${var.postgres_sql}
REDIS_URL=${var.redis_url}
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
NEW_RELIC_LICENSE_KEY=${var.new_relic_license_key}
NEW_RELIC_MONITOR_MODE=${var.new_relic_monitor_mode}
POSTGRES_SQL=${var.postgres_sql}
REDIS_URL=${var.redis_url}
REPORTS_BUCKET=${var.reports_bucket}
EOF
}
