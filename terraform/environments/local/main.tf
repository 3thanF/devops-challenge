provider "minikube" {
    kubernetes_version = "v1.27.4"
}

resource "minikube_cluster" "dev" {
    driver       = "docker"
    cluster_name = "dev-cluster"
    addons       = ["ingress]
}