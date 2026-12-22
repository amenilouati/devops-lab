
variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition = contains(
      ["development", "testing", "production"],
      var.environment
    )
    error_message = "Environment must be development, testing, or production."
  }
}

variable "namespace_name" {
  description = "Name of the Kubernetes namespace"
  type        = string
}

variable "additional_namespaces" {
  description = "Additional Kubernetes namespaces managed by Terraform"
  type        = set(string)
  default     = []
}
