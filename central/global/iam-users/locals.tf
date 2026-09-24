locals {
  user_names = [
    "dev-dummy-user-01",
    "dev-dummy-user-02",
    "dev-dummy-user-03",
    "dev-dummy-user-04",
    "dev-dummy-user-05",
    "dev-dummy-user-06",
    "dev-dummy-user-07",
    "dev-dummy-user-08",
    "dev-dummy-user-09",
    "dev-dummy-user-10",
  ]

  tags = {
    Account   = "central"
    ManagedBy = "Terraform"
    Purpose   = "Engineering IAM users"
  }
}
