variable "bucket_name" {
  description = "Globally unique name of the S3 bucket"
  type        = string
}

variable "force_destroy" {
  description = "Allow `terraform destroy` to delete a non-empty s3 bucket"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags applied to the buckets"
  type        = map(string)
  default     = {}
}

variable "versioning_enabled" {
  description = "Whether to keep old object versions."
  type        = bool
  default     = false
}

