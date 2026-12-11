
variable "kubernetes_version" {
  type    = string
  default = "1.36"
}

# VPC module
module "vpc" {
  source = "../../../modules/vpc"

  project_name        = var.project_name
  environment_name    = var.environment_name
  cluster_name        = var.cluster_name
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
}

# ECR module
module "ecr" {
  source = "../../../modules/ecr"

  project_name     = var.project_name
  repository_names = var.ecr_repository_names
}
module "dynamodb" {
  source = "../../../modules/dynamodb"

  project_name = var.project_name
}

module "eks" {
  source = "../../../modules/eks"

  cluster_name       = var.cluster_name
  kubernetes_version = "1.36"

  subnet_ids = module.vpc.public_subnet_ids

  node_group_name     = "shopops-node-group"
  node_instance_types = ["t3.medium"]

  desired_size = 2
  min_size     = 2
  max_size     = 2
}
