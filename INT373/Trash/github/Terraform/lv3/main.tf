# main.tf — Resource definitions using input variables.

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

locals {
  # Compose a unique bucket name using the prefix and environment variable.
  bucket_name = "${var.bucket_name_prefix}-${var.environment}-assets"

  # Merge common tags with resource-specific tags.
  resource_tags = merge(var.common_tags, {
    Environment = var.environment
  })
}

resource "aws_s3_bucket" "app_assets" {
  bucket = local.bucket_name
  tags   = local.resource_tags
}

resource "aws_s3_bucket_public_access_block" "app_assets_pab" {
  bucket                  = aws_s3_bucket.app_assets.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}