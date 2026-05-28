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

module "eks" {
  source = "./modules/eks"

  public_subnet_ids  = module.vpc.public_subnet_ids
  private_subnet_ids = module.vpc.private_subnet_ids
}
