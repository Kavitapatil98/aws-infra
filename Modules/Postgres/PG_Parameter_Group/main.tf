resource "aws_db_parameter_group" "amp_rds_parameter_group" {
  name   = var.parameter_group_name
  family = "postgres12"

  parameter {
    name  = "shared_preload_libraries"
    value = "pg_stat_statements"
  }
  lifecycle {
    ignore_changes = [
      parameter, # Ignore changes to the entire parameter block
    ]
  }
}
