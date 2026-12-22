resource "kubernetes_namespace" "this" {
  metadata {
    name = var.namespace_name

    labels = {
      app         = "devops-lab"
      environment = var.environment
      managed-by  = "terraform"
    }
  }
}