variable "name" {
  description = "IAM user name."
  type        = string
}

variable "path" {
  description = "Path under which to create the IAM user."
  type        = string
  default     = "/"
}

variable "force_destroy" {
  description = "Delete all access keys and signing certificates when destroying the user."
  type        = bool
  default     = false
}

variable "permissions_boundary" {
  description = "ARN of the policy to use as the user's permissions boundary."
  type        = string
  default     = null
}

variable "managed_policy_arns" {
  description = "Managed policy ARNs to attach directly to the user."
  type        = list(string)
  default     = []
}

variable "groups" {
  description = "IAM group names to add the user to."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags applied to the IAM user."
  type        = map(string)
  default     = {}
}
