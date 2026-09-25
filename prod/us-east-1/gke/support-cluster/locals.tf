locals {
  name               = "prod-support"
  vpc_cidr           = "10.21.0.0/16"
  availability_zones = data.aws_availability_zones.available.names

  public_subnet_cidrs = [
    for index, _ in local.availability_zones : cidrsubnet(local.vpc_cidr, 8, index)
  ]

  private_subnet_cidrs = [
    for index, _ in local.availability_zones : cidrsubnet(local.vpc_cidr, 4, index + 1)
  ]

  tags = {
    Environment = "prod"
    ManagedBy   = "Terraform"
    Purpose     = "Support cluster"
  }
}
