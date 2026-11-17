
# Isolated database subnets, one in each Availability Zone.
variable "database_subnet_cidrs" {
  description = "CIDR ranges for isolated database subnets."
  type        = list(string)
  default     = [
    "10.40.20.0/24",
    "10.40.21.0/24",
    "10.40.22.0/24"
  ]
}
