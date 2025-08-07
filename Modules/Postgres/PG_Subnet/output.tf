output "db_subnet_id" {
  value = "${aws_db_subnet_group.amp_db_subnet_group.id}"
}

output "db_subnet_arn" {
  value = "${aws_db_subnet_group.amp_db_subnet_group.arn}"
}

