module "data_bucket" {
  source             = "./modules/s3-bucket"
  bucket_name        = "${var.name_prefix}-data"
  versioning_enabled = true
  tags = {
    purpose     = "application-data"
    environment = var.environment
  }
  force_destroy = true
}


module "logs_bucket" {
  source             = "./modules/s3-bucket"
  bucket_name        = "${var.name_prefix}-logs"
  versioning_enabled = true
  force_destroy      = true
  tags = {
    purpose     = "access-logs"
    environment = var.environment
  }
}
