locals {
  member_user_names = [
    "dev-dummy-user-01",
    "dev-dummy-user-02",
    "dev-dummy-user-03",
    "dev-dummy-user-04",
  ]
}

module "iam_role" {
  source = "git::https://github.com/essanpupil/basic-infra.git//modules/resources/iam-role?ref=main"

  name                   = "frontend-eng"
  trusted_principal_arns = [for user_name in local.member_user_names : "arn:aws:iam::${var.central_account_id}:user/${user_name}"]
  tags = {
    Environment = "staging"
    ManagedBy   = "Terraform"
    Purpose     = "Engineering role"
  }
}
