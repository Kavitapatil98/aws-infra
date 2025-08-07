output "private_subnet_id_output" {
  value = aws_subnet.amp_private_subnet.*.id

}
output "public_subnet_id_output" {
  value = aws_subnet.amp_public_subnet.*.id

}