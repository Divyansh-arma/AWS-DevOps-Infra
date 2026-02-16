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
  region     = var.region
}

# VPC Module
module "vpc" {
  source          = "./Modules/VPC"
  vpc_name        = var.vpc_name
  region          = var.region
  Environment     = var.Environment
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
}

# EKS Module
module "eks" {
  source          = "./Modules/EKS"
  eks_name        = var.eks_name
  region          = var.region
  Environment     = var.Environment
  vpc_id          = module.vpc.vpc_id
  public_subnets  = module.vpc.public_subnets
  private_subnets = module.vpc.private_subnets
}