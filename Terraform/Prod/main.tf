terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.region
  access_key = "my-access-key"
  secret_key = "my-secret-key"
}

# VPC Module
module "vpc" {
  region = var.region
  source = "./modules/vpc"
  # vpc_id          = module.vpc.vpc_id
  Environment     = var.Environment
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  common_tags     = var.common_tags
}

# S3 Module
module "s3" {
  source      = "./modules/S3"
  bucket_name = var.bucket_name
}