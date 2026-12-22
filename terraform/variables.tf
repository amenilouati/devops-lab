variable "namespace_name" {
  description = "Name of the Kubernetes namespace"
  type        = string
  default     = "terraform-demo"
}

variable "additional_namespaces" {
  description = "Additional Kubernetes namespaces managed by Terraform"
  type        = set(string)

  default = [
    "monitoring-demo",
    "testing-demo"
  ]
}