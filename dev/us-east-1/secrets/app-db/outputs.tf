output "secret_arn" {
  description = "ARN of the dev application database secret."
  value       = module.app_db_secret.secret_arn
}

output "secret_name" {
  description = "Name of the dev application database secret."
  value       = module.app_db_secret.secret_name
}
