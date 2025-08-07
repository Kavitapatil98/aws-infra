output "parameter_group_id" {
  value = "${aws_db_parameter_group.amp_rds_parameter_group.id}"
}

output "parameter_group_arn" {
  value = "${aws_db_parameter_group.amp_rds_parameter_group.arn}"
}