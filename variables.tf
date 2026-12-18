variable "iam_password" {
  description = "Temporary console password for new IAM users"
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.iam_password) >= 12
    error_message = "The password must have at least 12 characters."
  }
}
