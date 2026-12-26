
# Terraform Configuration

terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0, < 7.0"
    }
  }
}

# AWS Provider Configuration

provider "aws" {
  region = "ap-south-1"

  default_tags {
    tags = {
      Project     = "AIOps-Sentinel"
      Environment = "Development"
      ManagedBy   = "Terraform"
    }
  }
}
