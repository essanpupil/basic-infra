variable "secret_string" {
  description = "Optional database secret value; stored in Terraform state when set."
  type        = string
  sensitive   = true
  default     = null
}
