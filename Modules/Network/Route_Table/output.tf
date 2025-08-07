output "aws_public_route_table_id_output" {
  description = "The ID of the public routing table"
  value       = aws_route_table.public_rt.id
}
output "aws_private_route_table_id_output" {
  description = "The ID of the private routing table"
  value       = aws_route_table.private_rt.id
}
