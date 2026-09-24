locals {
  member_user_names = [
    "dev-dummy-user-05",
    "dev-dummy-user-06",
    "dev-dummy-user-07",
  ]
}

module "iam_role" {
  source = "../../../../modules/resources/iam-role"

  name                   = "backend-eng"
  trusted_principal_arns = [for user_name in local.member_user_names : "arn:aws:iam::${var.central_account_id}:user/${user_name}"]
  tags = {
    Environment = "dev"
    ManagedBy   = "Terraform"
    Purpose     = "Engineering role"
  }
}
