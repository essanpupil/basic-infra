data "terraform_remote_state" "support_cluster" {
  backend = "s3"

  config = {
    bucket = var.terraform_state_bucket
    key    = "dev/us-east-1/gke/support-cluster.tfstate"
    region = "us-east-1"
  }
}

data "terraform_remote_state" "app_db_secret" {
  backend = "s3"

  config = {
    bucket = var.terraform_state_bucket
    key    = "dev/us-east-1/secrets/app-db.tfstate"
    region = "us-east-1"
  }
}

data "aws_secretsmanager_secret_version" "app_db" {
  secret_id = data.terraform_remote_state.app_db_secret.outputs.secret_arn
}

module "app_db" {
  source = "../../../../modules/resources/rds"

  identifier                 = "dev-app-db"
  db_name                    = "appdb"
  username                   = "app_admin"
  password                   = data.aws_secretsmanager_secret_version.app_db.secret_string
  vpc_id                     = data.terraform_remote_state.support_cluster.outputs.vpc_id
  subnet_ids                 = data.terraform_remote_state.support_cluster.outputs.private_subnet_ids
  allowed_security_group_ids = [data.terraform_remote_state.support_cluster.outputs.cluster_security_group_id]

  tags = {
    Environment = "dev"
    ManagedBy   = "Terraform"
    Purpose     = "Application database"
  }
}
