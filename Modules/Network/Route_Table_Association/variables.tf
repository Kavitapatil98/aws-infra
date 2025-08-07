variable "aws_public_route_table_id" {
  description = "The ID of the public routing table"
}
variable "aws_private_route_table_id" {
  description = "The ID of the private routing table"
}
variable "aws_public_subnet_id" {
  description = "The ID of the public subnet"
}
variable "aws_private_subnet_id" {
  description = "The ID of the private subnet"
}
variable "depends_on_public_subnet_id" {
  description = "The PUBLIC SUBNET ID for dependency"
}
variable "depends_on_private_subnet_id" {
  description = "The PRIVATE SUBNET ID for dependency"
}