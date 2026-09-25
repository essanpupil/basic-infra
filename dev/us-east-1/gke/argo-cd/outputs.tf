output "release_name" {
  description = "Helm release name for Argo CD."
  value       = helm_release.argo_cd.name
}

output "namespace" {
  description = "Kubernetes namespace where Argo CD is installed."
  value       = helm_release.argo_cd.namespace
}

output "chart_version" {
  description = "Installed Argo CD Helm chart version."
  value       = helm_release.argo_cd.version
}
