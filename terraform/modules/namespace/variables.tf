variable "namespace_name" {
  description = "Name of the Kubernetes namespace"
  type        = string

  validation {
    condition = (
      length(var.namespace_name) <= 63 &&
      can(regex("^[a-z0-9]([-a-z0-9]*[a-z0-9])?$", var.namespace_name))
    )

    error_message = "The namespace name must contain only lowercase letters, numbers, and hyphens, and must start and end with a letter or number. Maximum length: 63 characters."
  }
}

variable "environment" {
  description = "Environment of the namespace"
  type        = string
  default     = "development"
}