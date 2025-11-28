terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source = "./modules/vpc"

  name            = "my-vpc"
  cidr_block      = "10.0.0.0/16"
  azs             = ["us-east-1a", "us-east-1b"]
  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets = ["10.0.3.0/24", "10.0.4.0/24"]

  tags = {
    Project = "myvpc-anil"
    Env     = "uat"
  }
}

module "eks" {
  source = "./modules/eks"

  cluster_name       = "ABK-Demo-cluster"
  kubernetes_version = "1.32"

  vpc_id             = module.vpc.vpc_id
  private_subnet_ids = module.vpc.private_subnet_ids
  public_subnet_ids  = module.vpc.public_subnet_ids

  node_group_name    = "ABK-Demo-group"
  node_instance_type = "m7i-flex.large"

  node_desired_size = 2
  node_min_size     = 2
  node_max_size     = 2

  tags = {
    Project = "myvpc-anil"
    Env     = "uat"
  }
}
