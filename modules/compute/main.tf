variable "project_name" {}
variable "environment" {}
variable "deployment_slot" {}

locals {
  name_prefix = lower("${var.project_name}-${var.environment}")
  slot_name   = "${local.name_prefix}-${var.deployment_slot}"
}

resource "aws_ecs_cluster" "main" {
  name = "${local.name_prefix}-cluster"
}

resource "aws_cloudwatch_log_group" "app" {
  name = "/ecs/${local.slot_name}"
}
