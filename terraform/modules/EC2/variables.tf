
# ==========================================
# AIOps Sentinel - EC2 Module Variables
# ==========================================

variable "project_name" {
  description = "Name of the AIOps Sentinel project"
  type        = string
}

variable "environment" {
  description = "Deployment environment (dev, staging, prod)"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  description = "Public subnet ID where EC2 will be deployed"
  type        = string
}

variable "security_group_id" {
  description = "Security group ID attached to EC2"
  type        = string
}

variable "instance_profile" {
  description = "IAM instance profile name attached to EC2"
  type        = string
}

