data "terraform_remote_state" "support_cluster" {
  backend = "local"

  config = {
    path = "${path.root}/../../gke/support-cluster/terraform.tfstate"
  }
}

data "terraform_remote_state" "app_db_secret" {
  backend = "local"

  config = {
    path = "${path.root}/../../secrets/app-db/terraform.tfstate"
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
