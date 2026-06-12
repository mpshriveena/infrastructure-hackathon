# Terraform Variables

variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "prod"
}

variable "team" {
  description = "Team owning the infrastructure"
  type        = string
  default     = "platform"
}

variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "my-app"
}