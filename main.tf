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

resource "aws_s3_bucket" "logs" {
  bucket = "${var.project_name}-${var.environment}-logs"
}

module "compute_blue" {
  source          = "./modules/compute"
  project_name    = var.project_name
  environment     = var.environment
  deployment_slot = "blue"
}

module "compute_green" {
  source          = "./modules/compute"
  project_name    = var.project_name
  environment     = var.environment
  deployment_slot = "green"
}
