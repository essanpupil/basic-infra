# Argo CD on the support cluster

This stack installs the Argo CD Helm chart into the `argocd` namespace of the
`staging-support` EKS cluster. Apply `../support-cluster` first; this stack reads its
default local Terraform state file. It also requires AWS credentials with access
to the cluster and the AWS CLI installed for the Helm provider's EKS token exec
plugin.

The Argo CD server uses a `ClusterIP` service, so this stack does not create a
public load balancer. Access it through `kubectl port-forward` or add a separate
ingress configuration.
