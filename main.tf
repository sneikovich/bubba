provider "aws" {
  region = "eu-central-1"
}

module "vpc" {
  source = "./modules/vpc"
  # vpc_cidr = "10.0.0.0/16"
}
