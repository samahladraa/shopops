# Get the existing Learner Lab IAM role
data "aws_iam_role" "lab_role" {
  name = "LabRole"
}

# EKS control plane
resource "aws_eks_cluster" "main" {
  name     = var.cluster_name
  role_arn = data.aws_iam_role.lab_role.arn
  version  = var.kubernetes_version

  vpc_config {
    subnet_ids              = var.subnet_ids
    endpoint_private_access = true
    endpoint_public_access  = true
  }

  access_config {
    authentication_mode = "API_AND_CONFIG_MAP"
  }

  tags = {
    Name      = var.cluster_name
    Project   = "shopops"
    ManagedBy = "Terraform"
  }
}

# Managed worker nodes
resource "aws_eks_node_group" "main" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = var.node_group_name
  node_role_arn   = data.aws_iam_role.lab_role.arn
  subnet_ids      = var.subnet_ids

  instance_types = var.node_instance_types
  capacity_type  = "ON_DEMAND"
  disk_size      = 20

  scaling_config {
    desired_size = var.desired_size
    min_size     = var.min_size
    max_size     = var.max_size
  }

  update_config {
    max_unavailable = 1
  }

  tags = {
    Project   = "shopops"
    ManagedBy = "Terraform"
  }

  depends_on = [
    aws_eks_cluster.main
  ]
}

variable "ebs_csi_role_arn" {
  description = "ARN of the IAM role for the EBS CSI controller service account"
  type        = string
  default     = null
}

# EBS CSI Driver add-on
resource "aws_eks_addon" "ebs_csi" {
  cluster_name  = aws_eks_cluster.main.name
  addon_name    = "aws-ebs-csi-driver"
  addon_version = "v1.69.0-eksbuild.1"

  # Set this to the ARN of a dedicated IAM role
  # after that role has been created and configured for IRSA.
  service_account_role_arn = var.ebs_csi_role_arn

  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "PRESERVE"

  depends_on = [
    aws_eks_node_group.main
  ]
}
