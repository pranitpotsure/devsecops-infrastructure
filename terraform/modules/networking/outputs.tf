output "vpc_id" {
  description = "ID of the project VPC."
  value       = aws_vpc.this.id
}

output "public_subnet_ids" {
  description = "IDs of public subnets."
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs of private application subnets."
  value       = aws_subnet.private[*].id
}

output "database_subnet_ids" {
  description = "IDs of isolated database subnets."
  value       = aws_subnet.database[*].id
}

output "public_subnet_cidrs" {
  description = "CIDR ranges of public subnets."
  value       = aws_subnet.public[*].cidr_block
}

output "private_subnet_cidrs" {
  description = "CIDR ranges of private application subnets."
  value       = aws_subnet.private[*].cidr_block
}

output "database_subnet_cidrs" {
  description = "CIDR ranges of isolated database subnets."
  value       = aws_subnet.database[*].cidr_block
}

output "nat_gateway_ids" {
  description = "IDs of created NAT Gateways."
  value       = aws_nat_gateway.this[*].id
}

output "s3_endpoint_id" {
  description = "ID of the S3 Gateway VPC endpoint."
  value       = aws_vpc_endpoint.s3.id
}

# Dedicated application worker-node security group.
output "application_node_security_group_id" {
  description = "Security group attached to EKS application worker nodes."
  value       = aws_security_group.application_nodes.id
}
