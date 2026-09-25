locals {
  name                 = "staging-us-east-1"
  vpc_cidr             = "10.10.0.0/16"
  availability_zones   = ["us-east-1a", "us-east-1b"]
  public_subnet_cidrs  = ["10.10.0.0/24", "10.10.1.0/24"]
  private_subnet_cidrs = ["10.10.16.0/20", "10.10.32.0/20"]

  tags = {
    Environment = "staging"
    ManagedBy   = "Terraform"
  }
}
