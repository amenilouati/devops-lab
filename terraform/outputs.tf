
output "namespace_name" {
  description = "Main Kubernetes namespace"
  value       = module.terraform_demo.namespace_name
}

output "namespace_id" {
  description = "Main Kubernetes namespace ID"
  value       = module.terraform_demo.namespace_id
}

output "additional_namespace_names" {
  description = "Additional Kubernetes namespaces"
  value       = [for ns in module.additional : ns.namespace_name]
}
