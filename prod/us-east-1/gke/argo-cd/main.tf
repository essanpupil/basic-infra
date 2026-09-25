data "terraform_remote_state" "support" {
  backend = "local"

  config = {
    path = "${path.root}/../support-cluster/terraform.tfstate"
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
