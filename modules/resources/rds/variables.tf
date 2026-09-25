variable "identifier" {
  description = "Unique identifier for the RDS DB instance."
  type        = string
}

variable "db_name" {
  description = "Name of the initial PostgreSQL database."
  type        = string
}

variable "username" {
  description = "Master username for the PostgreSQL database."
  type        = string
}

variable "password" {
  description = "Master password for the PostgreSQL database. Terraform stores this value in state."
  type        = string
  sensitive   = true
}

variable "vpc_id" {
  description = "VPC ID where the database will be deployed."
  type        = string
}

variable "subnet_ids" {
  description = "Private subnet IDs in at least two Availability Zones for the DB subnet group."
  type        = list(string)
}

variable "allowed_security_group_ids" {
  description = "Security groups allowed to connect to PostgreSQL on the database port."
  type        = list(string)

  validation {
    condition     = length(var.allowed_security_group_ids) > 0
    error_message = "Provide at least one trusted security group ID."
  }
}

variable "port" {
  description = "PostgreSQL listener port."
  type        = number
  default     = 5432
}

variable "engine_version" {
  description = "PostgreSQL engine version; null uses the AWS default."
  type        = string
  default     = null
}

variable "instance_class" {
  description = "RDS DB instance class."
  type        = string
  default     = "db.t4g.micro"
}

variable "allocated_storage" {
  description = "Allocated storage size in GiB."
  type        = number
  default     = 20
}

variable "storage_type" {
  description = "RDS storage type."
  type        = string
  default     = "gp2"
}

variable "multi_az" {
  description = "Whether to create a Multi-AZ standby deployment."
  type        = bool
  default     = false
}

variable "backup_retention_period" {
  description = "Days to retain automated backups."
  type        = number
  default     = 1
}

variable "deletion_protection" {
  description = "Whether to prevent accidental deletion of the DB instance."
  type        = bool
  default     = false
}

variable "skip_final_snapshot" {
  description = "Whether to skip the final snapshot when deleting the DB instance."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to RDS resources."
  type        = map(string)
  default     = {}
}
