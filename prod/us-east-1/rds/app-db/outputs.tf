output "db_instance_endpoint" {
  description = "Endpoint for the prod application database."
  value       = module.app_db.db_instance_endpoint
}

output "db_instance_address" {
  description = "DNS address for the prod application database."
  value       = module.app_db.db_instance_address
}

output "db_instance_port" {
  description = "Port for the prod application database."
  value       = module.app_db.db_instance_port
}
