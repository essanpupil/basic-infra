output "cluster_name" {
  description = "EKS cluster name."
  value       = aws_eks_cluster.this.name
}

output "cluster_endpoint" {
  description = "EKS Kubernetes API endpoint."
  value       = aws_eks_cluster.this.endpoint
}

output "cluster_certificate_authority_data" {
  description = "Base64-encoded cluster CA certificate."
  value       = aws_eks_cluster.this.certificate_authority[0].data
  sensitive   = true
}

output "node_group_name" {
  description = "Name of the default workers node group."
  value       = try(module.node_groups["workers"].node_group_name, null)
}

output "node_group_names" {
  description = "EKS managed node group names keyed by their configured map key."
  value       = { for key, group in module.node_groups : key => group.node_group_name }
}
