locals {
  secret_name = "dev/app-db"

  tags = {
    Environment = "dev"
    ManagedBy   = "Terraform"
    Purpose     = "Application database credentials"
  }
}
