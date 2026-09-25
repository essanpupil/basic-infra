resource "random_password" "master" {
  length  = 32
  special = false
}

module "app_db_secret" {
  source = "git::https://github.com/essanpupil/basic-infra.git//modules/resources/secrets-manager-secret?ref=main"

  name                    = local.secret_name
  description             = "Database credentials for the staging application."
  secret_string           = random_password.master.result
  recovery_window_in_days = 30
  tags                    = local.tags
}
