locals {
  user_roles = {
    "dev-dummy-user-01" = "frontend-eng"
    "dev-dummy-user-02" = "frontend-eng"
    "dev-dummy-user-03" = "frontend-eng"
    "dev-dummy-user-04" = "frontend-eng"
    "dev-dummy-user-05" = "backend-eng"
    "dev-dummy-user-06" = "backend-eng"
    "dev-dummy-user-07" = "backend-eng"
    "dev-dummy-user-08" = "infra-eng"
    "dev-dummy-user-09" = "infra-eng"
    "dev-dummy-user-10" = "infra-eng"
  }

  tags = {
    Account   = "central"
    ManagedBy = "Terraform"
    Purpose   = "Engineering IAM users"
  }
}
