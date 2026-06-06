# outputs.tf — Declares values to display after 'terraform apply'.
# Outputs are also used to share values between modules.

output "bucket_name" {
  description = "The name of the S3 bucket that was created."
  value       = aws_s3_bucket.app_assets.bucket
}

output "bucket_arn" {
  description = "The Amazon Resource Name (ARN) of the bucket."
  value       = aws_s3_bucket.app_assets.arn
}

output "bucket_region" {
  description = "The AWS region where the bucket was created."
  value       = aws_s3_bucket.app_assets.region
}

output "environment" {
  description = "The environment this bucket belongs to."
  value       = var.environment
}