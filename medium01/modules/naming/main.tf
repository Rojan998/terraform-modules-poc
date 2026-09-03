locals {
  prefix = "${var.project}-${var.environment}"

  base_tags = {
    Project     = var.project
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}
