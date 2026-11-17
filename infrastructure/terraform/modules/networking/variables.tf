# Name prefix used for all networking resources.
variable "name" {
  description = "Name prefix for networking resources."
  type        = string
}

# VPC IPv4 address range.
variable "vpc_cidr" {
  description = "IPv4 CIDR range for the project VPC."
  type        = string
}

# Availability Zones used by the infrastructure.
variable "availability_zones" {
  description = "Availability Zones for the network."
  type        = list(string)

  validation {
    condition     = length(var.availability_zones) >= 2 && length(distinct(var.availability_zones)) == length(var.availability_zones)
    error_message = "Provide at least two unique Availability Zones."
  }
}

# Public subnet CIDRs, one per Availability Zone.
variable "public_subnet_cidrs" {
  description = "CIDR ranges for public subnets."
  type        = list(string)

  validation {
    condition     = length(var.public_subnet_cidrs) == length(var.availability_zones)
    error_message = "Provide exactly one public subnet CIDR per Availability Zone."
  }
}

# Private subnet CIDRs, one per Availability Zone.
variable "private_subnet_cidrs" {
  description = "CIDR ranges for private application subnets."
  type        = list(string)

  validation {
    condition     = length(var.private_subnet_cidrs) == length(var.availability_zones)
    error_message = "Provide exactly one private subnet CIDR per Availability Zone."
  }
}

# Isolated database subnet CIDRs, one per Availability Zone.
variable "database_subnet_cidrs" {
  description = "CIDR ranges for isolated database subnets."
  type        = list(string)

  validation {
    condition     = length(var.database_subnet_cidrs) == length(var.availability_zones)
    error_message = "Provide exactly one database subnet CIDR per Availability Zone."
  }
}

# Production networking uses NAT for private subnet outbound connectivity.
variable "enable_nat_gateway" {
  description = "Enable NAT Gateways for private subnet outbound connectivity."
  type        = bool
  default     = true
}

# Production baseline: one NAT Gateway per Availability Zone.
variable "single_nat_gateway" {
  description = "Use one shared NAT Gateway instead of one per Availability Zone."
  type        = bool
  default     = false
}

# Additional resource tags.
variable "tags" {
  description = "Tags applied to networking resources."
  type        = map(string)
  default     = {}
}
