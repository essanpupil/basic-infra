data "terraform_remote_state" "support" {
  backend = "s3"

  config = {
    bucket = var.terraform_state_bucket
    key    = "staging/us-east-1/gke/support-cluster.tfstate"
    region = "us-east-1"
  }
}

data "aws_eks_cluster" "support" {
  name = data.terraform_remote_state.support.outputs.cluster_name
}

resource "helm_release" "argo_cd" {
  name             = "argo-cd"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = "10.9.2"
  namespace        = "argocd"
  create_namespace = true
  atomic           = true
  cleanup_on_fail  = true
  wait             = true
  timeout          = 900

  values = [
    yamlencode({
      server = {
        service = {
          type = "ClusterIP"
        }
      }
    })
  ]
}
