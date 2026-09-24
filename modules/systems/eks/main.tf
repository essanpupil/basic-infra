module "vpc" {
  source = "../../resources/vpc"

  name                 = var.name
  cluster_name         = var.name
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  tags                 = var.tags
}

module "eks" {
  source = "../../resources/eks"

  name                         = var.name
  subnet_ids                   = module.vpc.private_subnet_ids
  kubernetes_version           = var.kubernetes_version
  endpoint_public_access       = var.endpoint_public_access
  endpoint_public_access_cidrs = var.endpoint_public_access_cidrs
  enabled_cluster_log_types    = var.enabled_cluster_log_types
  instance_types               = var.instance_types
  capacity_type                = var.capacity_type
  desired_size                 = var.desired_size
  min_size                     = var.min_size
  max_size                     = var.max_size
  node_groups                  = var.node_groups
  tags                         = var.tags
}
