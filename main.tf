provider "aws" {
  region = var.aws_region
}

terraform {
  backend "s3" {
    bucket  = "teno-wa-01"
    key     = "state/terraform.tfstate"
    region  = "eu-central-1"
    encrypt = true
  }
}

module "vpc" {
  source = "./modules/vpc"
  # vpc_cidr = "10.0.0.0/16"
}
