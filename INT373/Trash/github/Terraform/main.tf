# main.tf — Level 1: Local File Provider

# The 'terraform' block declares required providers.
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

# The 'local_file' resource creates a file on the local filesystem.
resource "local_file" "my_first_file" {
  filename = "${path.module}/hello_terraform.txt"
  content  = "Hello from Terraform! This file was created automatically."
}