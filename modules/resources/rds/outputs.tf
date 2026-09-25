output "db_instance_arn" {
  description = "ARN of the RDS DB instance."
  value       = aws_db_instance.this.arn
}

output "db_instance_endpoint" {
  description = "Address and port of the RDS DB instance."
  value       = aws_db_instance.this.endpoint
}

output "db_instance_address" {
  description = "DNS address of the RDS DB instance."
  value       = aws_db_instance.this.address
}

output "db_instance_port" {
  description = "Port used by the RDS DB instance."
  value       = aws_db_instance.this.port
}

output "security_group_id" {
  description = "Security group attached to the RDS DB instance."
  value       = aws_security_group.this.id
}
