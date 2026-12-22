
module "terraform_demo" {
  source = "./modules/namespace"

  namespace_name = var.namespace_name
  environment    = "development"
}

module "additional" {
  source   = "./modules/namespace"
  for_each = var.additional_namespaces

  namespace_name = each.value
  environment    = "development"
}

# Preserve the existing Terraform state addresses

moved {
  from = kubernetes_namespace.terraform_demo
  to   = module.terraform_demo.kubernetes_namespace.this
}

moved {
  from = kubernetes_namespace.additional["monitoring-demo"]
  to   = module.additional["monitoring-demo"].kubernetes_namespace.this
}

moved {
  from = kubernetes_namespace.additional["testing-demo"]
  to   = module.additional["testing-demo"].kubernetes_namespace.this
}
