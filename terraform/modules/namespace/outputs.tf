output "namespace_name" {
  description = "Created namespace name"
  value       = kubernetes_namespace.this.metadata[0].name
}

output "namespace_id" {
  description = "Created namespace ID"
  value       = kubernetes_namespace.this.id
}