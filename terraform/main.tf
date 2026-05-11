terraform {
  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.0"
    }
  }
}

provider "helm" {
  kubernetes = {
    config_path = "~/.kube/config"
  }
}

resource "helm_release" "basicservice" {
  name      = "basicservice"
  chart     = "../helm/basicservice"
  namespace = "default"

  wait    = true
  timeout = 300
}