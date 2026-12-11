
variable "project_name" {
  description = "Project name"
  type        = string
  default     = "shopops"
}

variable "environment_name" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "eks-shopops"
}

variable "vpc_cidr" {
  description = "VPC network CIDR"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs"
  type        = list(string)

  default = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]
}

variable "ecr_repository_names" {
  description = "Retail Store microservice repositories"
  type        = set(string)

  default = [
    "ui",
    "catalog",
    "carts",
    "orders",
    "checkout"
  ]
}
