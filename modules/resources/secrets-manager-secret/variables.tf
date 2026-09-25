variable "name" {
  description = "Name of the Secrets Manager secret."
  type        = string
}

variable "description" {
  description = "Description of the secret."
  type        = string
  default     = null
}

variable "secret_string" {
  description = "Optional secret value. Terraform stores this value in its state."
  type        = string
  sensitive   = true
  default     = null
}

variable "kms_key_id" {
  description = "Optional KMS key ID or ARN used to encrypt the secret."
  type        = string
  default     = null
}

variable "recovery_window_in_days" {
  description = "Days before a deleted secret is permanently removed; use 0 for immediate deletion."
  type        = number
  default     = 30

  validation {
    condition     = var.recovery_window_in_days == 0 || (var.recovery_window_in_days >= 7 && var.recovery_window_in_days <= 30)
    error_message = "Set the recovery window to 0 or a value from 7 to 30 days."
  }
}

variable "tags" {
  description = "Tags applied to the secret."
  type        = map(string)
  default     = {}
}
