module "app_db_secret" {
  source = "../../../../modules/resources/secrets-manager-secret"

  name                    = local.secret_name
  description             = "Database credentials for the dev application."
  secret_string           = var.secret_string
  recovery_window_in_days = 30
  tags                    = local.tags
}
