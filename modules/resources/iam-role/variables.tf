variable "name" {
  description = "IAM role name."
  type        = string
}

variable "trusted_service" {
  description = "Optional AWS service principal allowed to assume this role."
  type        = string
  default     = null
}

variable "trusted_principal_arns" {
  description = "AWS principal ARNs allowed to assume this role."
  type        = list(string)
  default     = []
}

variable "managed_policy_arns" {
  description = "AWS managed policy ARNs to attach to the role."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags applied to the IAM role."
  type        = map(string)
  default     = {}
}
