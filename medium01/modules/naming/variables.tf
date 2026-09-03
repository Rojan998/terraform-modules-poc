variable "project" {
  description = "Project slug, lowercase"
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,20}$", var.project))
    error_message = "Project slug must be lowercase, start with a letter, and be 2-20 characters long, containing only letters, numbers, and hyphens."
  }
}

variable "environment" {
  type        = string
  description = "Deployment environment."

  validation {
    condition     = contains(["dev", "stage", "prod"], lower(trimspace(var.environment)))
    error_message = "Environment must be one of: dev, stage, prod."
  }
}

variable "owner" {
  type        = string
  description = "Team or person accountable for the stack"
}

variable "extra_tags" {
  type        = map(string)
  description = "Additional tags merged over the default tags"
  default     = {}
}
