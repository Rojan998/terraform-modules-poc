variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "name_prefix" {
  description = "Prefix for bucket. Must be globally unique, so use something like your initials"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "profile" {
  description = "AWS profile name"
  type        = string
  default     = "terraform-dev"
}
