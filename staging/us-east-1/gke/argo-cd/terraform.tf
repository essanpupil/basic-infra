terraform {
  required_version = ">= 1.9.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0, < 7.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = ">= 3.0, < 4.0"
    }
  }
}

provider "aws" {
  region  = "us-east-1"
  profile = "staging"
}

provider "helm" {
  kubernetes = {
    host                   = data.aws_eks_cluster.support.endpoint
    cluster_ca_certificate = base64decode(data.aws_eks_cluster.support.certificate_authority[0].data)

    exec = {
      api_version = "client.authentication.k8s.io/v1beta1"
      command     = "aws"
      args = [
        "eks",
        "get-token",
        "--cluster-name",
        data.terraform_remote_state.support.outputs.cluster_name,
        "--region",
        "us-east-1",
        "--profile",
        "staging",
      ]
    }
  }
}
