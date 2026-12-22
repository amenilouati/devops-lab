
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

  validation {
    condition = alltrue([
      for name in var.additional_namespaces :
      length(name) <= 63 &&
      can(regex("^[a-z0-9]([-a-z0-9]*[a-z0-9])?$", name))
    ])

    error_message = "All additional namespace names must contain only lowercase letters, numbers, and hyphens, start and end with a letter or number, and have a maximum length of 63 characters."
  }
}
