locals {
  secret_name = "prod/app-db"

  tags = {
    Environment = "prod"
    ManagedBy   = "Terraform"
    Purpose     = "Application database credentials"
  }
}
