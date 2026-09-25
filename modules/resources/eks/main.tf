module "cluster_role" {
  source = "../iam-role"

  name                = "${var.name}-cluster"
  trusted_service     = "eks.amazonaws.com"
  managed_policy_arns = ["arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"]
  tags                = var.tags
}

resource "aws_eks_cluster" "this" {
  name     = var.name
  role_arn = module.cluster_role.role_arn
  version  = var.kubernetes_version

  vpc_config {
    subnet_ids              = var.subnet_ids
    endpoint_private_access = true
    endpoint_public_access  = var.endpoint_public_access
    public_access_cidrs     = var.endpoint_public_access_cidrs
  }

  enabled_cluster_log_types = var.enabled_cluster_log_types
  tags                      = var.tags
}

module "node_role" {
  source = "../iam-role"

  name            = "${var.name}-node"
  trusted_service = "ec2.amazonaws.com"
  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy",
    "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy",
    "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly",
  ]
  tags = var.tags
}

module "node_groups" {
  for_each = local.node_groups
  source   = "../eks-node-group"

  cluster_name    = aws_eks_cluster.this.name
  node_group_name = "${var.name}-${each.key}"
  node_role_arn   = module.node_role.role_arn
  subnet_ids      = var.subnet_ids
  instance_types  = each.value.instance_types
  ami_type        = each.value.ami_type
  capacity_type   = each.value.capacity_type
  desired_size    = each.value.desired_size
  min_size        = each.value.min_size
  max_size        = each.value.max_size
  tags            = var.tags
}
