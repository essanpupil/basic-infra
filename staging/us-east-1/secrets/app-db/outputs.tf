output "secret_arn" {
  description = "ARN of the staging application database secret."
  value       = module.app_db_secret.secret_arn
}

output "secret_name" {
  description = "Name of the staging application database secret."
  value       = module.app_db_secret.secret_name
}
