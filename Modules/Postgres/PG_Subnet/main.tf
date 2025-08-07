resource "aws_db_subnet_group" "amp_db_subnet_group" {
  name        = "${var.db_subnet_group_name}"

  subnet_ids  = "${var.subnet_id_output}"

  depends_on = [ var.depends_on_subnet_id_output ]
}





