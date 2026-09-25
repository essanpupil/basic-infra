locals {
  secret_name = "staging/app-db"

  tags = {
    Environment = "staging"
    ManagedBy   = "Terraform"
    Purpose     = "Application database credentials"
  }
}
