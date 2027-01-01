
# ==========================================
# AIOps Sentinel - S3 Module Variables
# ==========================================

variable "bucket_name" {
  description = "Globally unique name of the S3 bucket"
  type        = string
}

variable "project_name" {
  description = "Name of the AIOps Sentinel project"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}
