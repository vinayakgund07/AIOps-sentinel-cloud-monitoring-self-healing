
output "aws_region" {
  description = "AWS deployment region"
  value       = var.aws_region
}

output "project_name" {
  description = "Project name"
  value       = var.project_name
}

output "environment" {
  description = "Deployment environment"
  value       = var.environment
}

output "vpc_cidr" {
  description = "Configured VPC CIDR block"
  value       = var.vpc_cidr
}

output "public_subnet_cidr" {
  description = "Configured public subnet CIDR"
  value       = var.public_subnet_cidr
}
