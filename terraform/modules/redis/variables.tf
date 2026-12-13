
variable "name" {
  description = "Unique ElastiCache replication group name."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID hosting the Redis cluster."
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for Redis."
  type        = list(string)

  validation {
    condition     = length(var.private_subnet_ids) >= 2
    error_message = "Provide at least two private subnets in different Availability Zones."
  }
}

variable "application_security_group_id" {
  description = "EKS application node security group allowed to access Redis."
  type        = string
}

variable "engine_version" {
  description = "Redis engine version supported by ElastiCache."
  type        = string
}

variable "node_type" {
  description = "ElastiCache node instance type."
  type        = string
  default     = "cache.t3.micro"
}

variable "parameter_group_name" {
  description = "Redis parameter group compatible with the selected engine version."
  type        = string
  default     = "default.redis7"
}

variable "auth_token" {
  description = "Redis AUTH token. Supply securely; never commit its value."
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.auth_token) >= 16 && length(var.auth_token) <= 128
    error_message = "Redis AUTH token must contain between 16 and 128 characters."
  }
}

variable "tags" {
  description = "Common tags for Redis resources."
  type        = map(string)
  default     = {}
}
