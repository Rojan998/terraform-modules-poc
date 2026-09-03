variable "bucket_name" {
  description = "Globally Unique bucket name"
  type        = string
  validation {
    condition     = length(var.bucket_name) >= 3 && length(var.bucket_name) <= 63
    error_message = "S3 Bucket names must be 3-63 characters"
  }
}

variable "versioning_enabled" {
  type        = bool
  default     = true
  description = "Boolean flag to set versioning"
}

variable "force_destroy" {
  default = false
  type    = bool
}

variable "lifecycle_rules" {
  description = "Lifecycle rules. Empty list disables lifecycle management"
  type = list(obejct({
    id                         = string
    prefix                     = optional(string, "")
    enabled                    = optional(bool, true)
    expiration_days            = optional(number)
    noncurrent_expiration_days = optional(number, 90)
    transition_to_ia_days      = optional(number)
  }))
  default = []
  validation {
    condition     = length(distinct([for rule in var.lifecycle_rules : rule.id])) == length(var.lifecycle_rules)
    error_message = "lifecycle_rules ids must be unique"
  }
}

variable "tags" {
  default = {}
  type    = map(string)
}
