# ---------------------------------------------------------------------------------------------------------------------
# ¦ PROVIDER
# ---------------------------------------------------------------------------------------------------------------------
provider "aws" {
  region = "eu-central-1"

  default_tags {
    tags = local.default_tags
  }
}

# ---------------------------------------------------------------------------------------------------------------------
# ¦ REQUIREMENTS
# ---------------------------------------------------------------------------------------------------------------------
terraform {
  required_version = ">= 1.5.7"

  # provider versions are pinned exactly, .terraform.lock.hcl pins their checksums (update both together)
  required_providers {
    aws = {
      source                = "hashicorp/aws"
      version               = "6.75.0"
      configuration_aliases = []
    }
  }
}

# ---------------------------------------------------------------------------------------------------------------------
# ¦ DATA
# ---------------------------------------------------------------------------------------------------------------------
data "aws_region" "default" {}
data "aws_caller_identity" "current" {}

# ---------------------------------------------------------------------------------------------------------------------
# ¦ LOCALS
# ---------------------------------------------------------------------------------------------------------------------
locals {
  # default tags are applied to all resources the provider creates
  default_tags = {
    ManagedBy     = "OpenTofu"
    ProvisionedBy = "aws-c2-log-archive"
    # aws product tag
    aws-apn-id = "pc:c1ztn0gbrzi3judwmfx1lrq1t"
  }
}
