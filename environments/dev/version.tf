terraform {
  # Restricts the Terraform CLI version
  required_version = "~> 1.11.4"

  # Restricts specific provider versions (e.g., AWS)
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.75.0"
    }
  }
}

