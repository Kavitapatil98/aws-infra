output "rds_endpoint" {
  description = "The endpoint of the created RDS instance."
  value       = "${aws_db_instance.amp_postgresql.endpoint}"
}

output "rds_arn" {
  value = "${aws_db_instance.amp_postgresql.arn}"
}

output "rds_db_name" {
  value = aws_db_instance.amp_postgresql.db_name
}

output "rds_address" {
  value = aws_db_instance.amp_postgresql.address
}