variable "function_name" {
  type = string
}

variable "source_dir" {
  type        = string
  description = "Directory containing the handler source. Zipped at plan time"
}

variable "handler" {
  type    = string
  default = "index.handler"
}

variable "runtime" {
  type    = string
  default = "python3.12"
}

variable "memory_size" {
  type    = number
  default = 128
  validation {
    condition     = var.memory_size >= 128 && var.memory_size <= 1024
    error_message = "memory_size must be between 128 and 1024  MB"
  }
}

variable "timeout" {
  type    = number
  default = 10
}

variable "environment_variables" {
  type    = map(string)
  default = {}
}

variable "log_retention_days" {
  type    = number
  default = 14
}

variable "extra_policy_statements" {
  description = "Extra IAM statements attached to the execution role"
  type = list(objects({
    sid       = optional(string)
    actions   = list(string)
    resources = list(string)
    effect    = optional(string, "Allow")
  }))
  default = []
}


variable "tags" {
  type    = map(string)
  default = {}
}
