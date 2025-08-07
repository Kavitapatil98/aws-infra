resource "aws_route_table_association" "public_rt_association" {
  count          = length(var.aws_public_subnet_id)
  route_table_id = var.aws_public_route_table_id
  subnet_id      = element(var.aws_public_subnet_id, count.index)
  depends_on     = [var.depends_on_public_subnet_id, var.aws_public_route_table_id]

}
resource "aws_route_table_association" "private_rt_association" {
  count          = length(var.aws_private_subnet_id)
  route_table_id = var.aws_private_route_table_id
  subnet_id      = element(var.aws_private_subnet_id, count.index)
  depends_on     = [var.depends_on_private_subnet_id, var.aws_private_route_table_id]
}
