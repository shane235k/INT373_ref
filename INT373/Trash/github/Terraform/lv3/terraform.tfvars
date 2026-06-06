# terraform.tfvars — Provide actual values for your variables.
# This file is like a .env file. Do NOT commit it to Git if it contains secrets!

bucket_name_prefix = "myapp-yourname"
environment        = "dev"
aws_region         = "us-east-1"

common_tags = {
  ManagedBy = "Terraform"
  Project   = "StudentLab"
  Owner     = "your.email@example.com"
}