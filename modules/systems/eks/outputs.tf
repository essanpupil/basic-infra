output "cluster_name" {
  description = "EKS cluster name."
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "EKS Kubernetes API endpoint."
  value       = module.eks.cluster_endpoint
}

output "cluster_certificate_authority_data" {
  description = "Base64-encoded EKS cluster CA certificate."
  value       = module.eks.cluster_certificate_authority_data
  sensitive   = true
}

output "cluster_security_group_id" {
  description = "Security group ID used by the EKS cluster and managed nodes."
  value       = module.eks.cluster_security_group_id
}

output "node_group_name" {
  description = "Name of the default workers node group, or null when custom node groups are configured."
  value       = module.eks.node_group_name
}

output "node_group_names" {
  description = "EKS managed node group names keyed by their configured map key."
  value       = module.eks.node_group_names
}

output "vpc_id" {
  description = "VPC ID for the EKS system."
  value       = module.vpc.vpc_id
}

output "private_subnet_ids" {
  description = "Private subnet IDs used by EKS and the managed node group."
  value       = module.vpc.private_subnet_ids
}

output "public_subnet_ids" {
  description = "Public subnet IDs for load balancers."
  value       = module.vpc.public_subnet_ids
}
