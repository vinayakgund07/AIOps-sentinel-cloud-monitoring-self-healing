
variable "project_name" {
  description = "Name of the AIOps Sentinel project"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for the public subnet"
  type        = string
}

variable "allowed_ssh_cidrs" {
  description = "CIDR ranges allowed to access SSH"
  type        = list(string)
  default     = []
}

variable "allowed_http_cidrs" {
  description = "CIDR ranges allowed to access HTTP"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}
