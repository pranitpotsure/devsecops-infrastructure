# VPC ID.
output "vpc_id" {
  description = "ID of the project VPC."
  value       = aws_vpc.this.id
}

# Public subnet IDs.
output "public_subnet_ids" {
  description = "IDs of public subnets."
  value       = aws_subnet.public[*].id
}

# Private application subnet IDs.
output "private_subnet_ids" {
  description = "IDs of private application subnets."
  value       = aws_subnet.private[*].id
}

# Isolated database subnet IDs.
output "database_subnet_ids" {
  description = "IDs of isolated database subnets."
  value       = aws_subnet.database[*].id
}

# Public subnet CIDRs.
output "public_subnet_cidrs" {
  description = "CIDR ranges of public subnets."
  value       = aws_subnet.public[*].cidr_block
}

# Private subnet CIDRs.
output "private_subnet_cidrs" {
  description = "CIDR ranges of private application subnets."
  value       = aws_subnet.private[*].cidr_block
}

# Database subnet CIDRs.
output "database_subnet_cidrs" {
  description = "CIDR ranges of isolated database subnets."
  value       = aws_subnet.database[*].cidr_block
}

# NAT Gateway IDs.
output "nat_gateway_ids" {
  description = "IDs of created NAT Gateways."
  value       = aws_nat_gateway.this[*].id
}

# S3 Gateway endpoint ID.
output "s3_endpoint_id" {
  description = "ID of the S3 Gateway VPC endpoint."
  value       = aws_vpc_endpoint.s3.id
}
