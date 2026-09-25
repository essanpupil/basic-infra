locals {
  node_groups = var.node_groups != null ? var.node_groups : {
    workers = {
      instance_types = var.instance_types
      ami_type       = null
      capacity_type  = var.capacity_type
      desired_size   = var.desired_size
      min_size       = var.min_size
      max_size       = var.max_size
    }
  }
}
