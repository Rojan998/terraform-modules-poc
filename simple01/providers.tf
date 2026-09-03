terraform {
  # backend "s3" {
  #   bucket       = "rojan-adhikari-tf-course-state-bucket"
  #   key          = "simple01/dev/terraform.tfstate"
  #   region       = "us-east-1"
  #   use_lockfile = true
  #   encrypt      = true
  # }
  required_version = ">=1.5"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">=5.0"
    }
  }
}

provider "aws" {
  region  = var.region
  profile = var.profile
}
