variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment_name" {
  description = "Deployment environment"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks of public subnets"
  type        = list(string)
}

variable "cluster_name" {
  description = "EKS cluster name used for subnet discovery"
  type        = string
}
