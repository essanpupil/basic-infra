output "cluster_name" {
  description = "EKS cluster name."
  value       = module.support_cluster.cluster_name
}

output "cluster_endpoint" {
  description = "EKS Kubernetes API endpoint."
  value       = module.support_cluster.cluster_endpoint
}

output "node_group_names" {
  description = "Managed node group names."
  value       = module.support_cluster.node_group_names
}

output "vpc_id" {
  description = "VPC ID created for the cluster."
  value       = module.support_cluster.vpc_id
}
