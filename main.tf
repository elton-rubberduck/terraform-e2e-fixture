provider "aws" {
  region = "ca-central-1"
}

variable "project_name" {
  default = "fixture"
}

variable "environment" {
  default = "staging"
}

variable "recorder_name" {
  default = "default"
}

resource "aws_config_configuration_recorder_status" "recorder_status" {
  # We have an explicit deny on deleting this, so keeping it set to true
  name       = var.recorder_name
  is_enabled = true
}

resource "aws_s3_bucket" "logs" {
  bucket = "${var.project_name}-${var.environment}-logs"
}
