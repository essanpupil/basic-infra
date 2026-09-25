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

output "private_subnet_ids" {
  description = "Private subnet IDs available to the RDS subnet group."
  value       = module.support_cluster.private_subnet_ids
}

output "cluster_security_group_id" {
  description = "EKS cluster security group ID for database ingress rules."
  value       = module.support_cluster.cluster_security_group_id
}
