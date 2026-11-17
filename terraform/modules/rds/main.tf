# -------------------------------------------------------------------
# RDS DATABASE SUBNET GROUP
# -------------------------------------------------------------------

resource "aws_db_subnet_group" "this" {
  name        = "${var.identifier}-subnets"
  description = "Isolated database subnets for Bagisto MySQL"
  subnet_ids  = var.private_subnet_ids

  tags = merge(var.tags, {
    Name = "${var.identifier}-subnets"
  })
}

# -------------------------------------------------------------------
# DATABASE SECURITY GROUP
# -------------------------------------------------------------------

resource "aws_security_group" "database" {
  name        = "${var.identifier}-database"
  description = "Restricted MySQL access from approved application security groups"
  vpc_id      = var.vpc_id

  dynamic "ingress" {
    for_each = var.allowed_security_group_ids

    content {
      description     = "MySQL access from approved application security group"
      from_port       = 3306
      to_port         = 3306
      protocol        = "tcp"
      security_groups = [ingress.value]
    }
  }

  # Security groups are stateful. Responses to permitted connections
  # are automatically allowed.
  egress {
    description = "Allow database outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "${var.identifier}-database"
  })
}

# -------------------------------------------------------------------
# AMAZON RDS MYSQL INSTANCE
# -------------------------------------------------------------------

resource "aws_db_instance" "this" {
  identifier = var.identifier

  engine         = "mysql"
  engine_version = var.engine_version
  instance_class = var.instance_class

  db_name  = var.database_name
  username = var.master_username

  # AWS generates and manages the master password in Secrets Manager.
  manage_master_user_password = true

  # Encrypted database storage with autoscaling.
  allocated_storage     = var.allocated_storage
  max_allocated_storage = var.max_allocated_storage
  storage_type          = "gp3"
  storage_encrypted     = true

  # Private database networking.
  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = [aws_security_group.database.id]
  publicly_accessible    = false

  # Production-oriented availability.
  multi_az = var.multi_az

  # Automated backup and recovery.
  backup_retention_period = var.backup_retention_period
  copy_tags_to_snapshot   = true

  # Protect the database against accidental deletion.
  deletion_protection = var.deletion_protection

  # A final snapshot is required when skip_final_snapshot is false.
  skip_final_snapshot       = var.skip_final_snapshot
  final_snapshot_identifier = var.final_snapshot_identifier

  auto_minor_version_upgrade = true

  tags = merge(var.tags, {
    Name = var.identifier
  })

  depends_on = [
    aws_db_subnet_group.this,
    aws_security_group.database
  ]
}
