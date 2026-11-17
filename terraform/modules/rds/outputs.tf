# Database endpoint including port.
output "endpoint" {
  description = "RDS endpoint hostname and port."
  value       = aws_db_instance.this.endpoint
}

# Database hostname.
output "address" {
  description = "RDS database hostname."
  value       = aws_db_instance.this.address
}

# Database port.
output "port" {
  description = "RDS database port."
  value       = aws_db_instance.this.port
}

# Database name.
output "database_name" {
  description = "Initial database name."
  value       = aws_db_instance.this.db_name
}

# Database security group ID.
output "security_group_id" {
  description = "Security group attached to the database."
  value       = aws_security_group.database.id
}

# AWS-managed master credential secret ARN.
output "managed_master_user_secret_arn" {
  description = "ARN of the RDS-managed master credential secret."
  value       = aws_db_instance.this.master_user_secret[0].secret_arn
}

# RDS instance identifier.
output "instance_identifier" {
  description = "RDS database instance identifier."
  value       = aws_db_instance.this.identifier
}
