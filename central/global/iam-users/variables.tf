variable "dev_account_id" {
  description = "AWS account ID where the dev engineering roles are deployed."
  type        = string
}

variable "staging_account_id" {
  description = "AWS account ID where the staging engineering roles are deployed."
  type        = string
}

variable "prod_account_id" {
  description = "AWS account ID where the production engineering roles are deployed."
  type        = string
}
