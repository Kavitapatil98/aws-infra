resource "aws_db_instance" "amp_postgresql" {
  allocated_storage          = var.allocated_storage
  storage_type               = var.storage_type
  engine                     = "postgres"
  engine_version             = var.engine_version
  identifier                 = "pg-${var.db_name_identifier}"
  instance_class             = var.instance_type
  db_name                    = var.db_name
  username                   = var.db_username
  password                   = var.db_password
  parameter_group_name       = var.parameter_group_name
  skip_final_snapshot        = true
  publicly_accessible        = var.postgres_public_access
  auto_minor_version_upgrade = true
  storage_encrypted          = true
  backup_retention_period    = var.backup_retention_period #backup retention period to 7 days

  vpc_security_group_ids = var.security_group_ids
  db_subnet_group_name   = var.db_subnet_group_name

  timeouts {
    create = "3h"
    delete = "3h"
    update = "3h"
  }

  depends_on = [
    var.depends_on_vpc_id,
    var.depends_on_db_subnet_group_id,
  ]
}

resource "aws_secretsmanager_secret" "rds_postgres_credentials" {
  name                    = "${var.project_name}-${var.project_environment_name}-rds-postgres-credentials"
  description             = "RDS Creds For ${var.server_environment}"
  recovery_window_in_days = 0
  lifecycle {
    ignore_changes = [name, description]
  }
}

resource "aws_secretsmanager_secret_version" "rds_postgres_credentials_version" {
  secret_id = aws_secretsmanager_secret.rds_postgres_credentials.id
  secret_string = jsonencode({
    username = var.db_username,
    password = var.db_password
  })
  lifecycle {
    ignore_changes = [secret_string, secret_id]
  }
}
