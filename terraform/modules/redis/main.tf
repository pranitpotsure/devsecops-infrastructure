
# ------------------------------------------------------------
# ELASTICACHE SUBNET GROUP
# ------------------------------------------------------------

resource "aws_elasticache_subnet_group" "this" {
  name        = "${var.name}-subnets"
  description = "Private subnets for Bagisto Redis"
  subnet_ids  = var.private_subnet_ids

  tags = merge(var.tags, {
    Name = "${var.name}-subnets"
  })
}

# ------------------------------------------------------------
# REDIS SECURITY GROUP
# ------------------------------------------------------------

resource "aws_security_group" "redis" {
  name        = "${var.name}-redis"
  description = "Allow Redis access only from EKS application nodes"
  vpc_id      = var.vpc_id

  ingress {
    description     = "Redis access from EKS application nodes"
    from_port       = 6379
    to_port         = 6379
    protocol        = "tcp"
    security_groups = [var.application_security_group_id]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "${var.name}-redis"
  })
}

# ------------------------------------------------------------
# AUTHENTICATED REDIS REPLICATION GROUP
# ------------------------------------------------------------

resource "aws_elasticache_replication_group" "this" {
  replication_group_id = var.name
  description          = "Authenticated Redis cache for Bagisto"

  engine         = "redis"
  engine_version = var.engine_version
  node_type      = var.node_type

  port                 = 6379
  parameter_group_name = var.parameter_group_name

  num_cache_clusters = 1

  subnet_group_name  = aws_elasticache_subnet_group.this.name
  security_group_ids = [aws_security_group.redis.id]

  transit_encryption_enabled = true
  at_rest_encryption_enabled = true
  auth_token                 = var.auth_token

  automatic_failover_enabled = false
  multi_az_enabled           = false

  auto_minor_version_upgrade = true

  snapshot_retention_limit = 1

  tags = merge(var.tags, {
    Name = var.name
  })

  depends_on = [
    aws_elasticache_subnet_group.this,
    aws_security_group.redis
  ]
}
