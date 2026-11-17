# Unique RDS instance identifier.
variable "identifier" {
  description = "Unique identifier for the RDS instance."
  type        = string
}

# MySQL engine version supported in the selected AWS region.
variable "engine_version" {
  description = "MySQL engine version for RDS."
  type        = string
}

# Isolated database subnet IDs.
variable "private_subnet_ids" {
  description = "Isolated subnet IDs used by the RDS subnet group."
  type        = list(string)

  validation {
    condition     = length(var.private_subnet_ids) >= 2
    error_message = "RDS requires at least two subnet IDs in different Availability Zones."
  }
}

# VPC hosting the database.
variable "vpc_id" {
  description = "VPC ID where the database is deployed."
  type        = string
}

# Approved application security groups.
variable "allowed_security_group_ids" {
  description = "Security group IDs allowed to connect on MySQL port 3306."
  type        = list(string)
  default     = []
}

# Database instance configuration.
variable "instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  description = "Initial database storage in GiB."
  type        = number
  default     = 20
}

variable "max_allocated_storage" {
  description = "Maximum database storage autoscaling limit in GiB."
  type        = number
  default     = 100
}

variable "database_name" {
  description = "Initial MySQL database name."
  type        = string
  default     = "bagisto"
}

variable "master_username" {
  description = "RDS master username."
  type        = string
  default     = "bagistoadmin"
}

# Production availability configuration.
variable "multi_az" {
  description = "Deploy a standby database in another Availability Zone."
  type        = bool
  default     = true
}

variable "backup_retention_period" {
  description = "Number of days to retain automated database backups."
  type        = number
  default     = 7

  validation {
    condition     = var.backup_retention_period >= 1 && var.backup_retention_period <= 35
    error_message = "Backup retention must be between 1 and 35 days."
  }
}

# Database deletion and snapshot protection.
variable "deletion_protection" {
  description = "Prevent accidental database deletion."
  type        = bool
  default     = true
}

variable "skip_final_snapshot" {
  description = "Skip the final snapshot when deleting the database."
  type        = bool
  default     = false
}

variable "final_snapshot_identifier" {
  description = "Unique identifier for the final database snapshot."
  type        = string
}

# Common resource tags.
variable "tags" {
  description = "Tags applied to RDS resources."
  type        = map(string)
  default     = {}
}
