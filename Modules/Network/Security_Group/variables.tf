variable "aws_vpc_id" {
  description = "The ID of the VPC"
}
variable "server_environment" {
  description = "The name of the environment in which the resources are created"
}
variable "project_environment_name" {
  description = "Name of the project environement eg.test/dev/prod"
}
variable "project_name" {
  description = "Name of the project"
}
variable "depends_on_vpc_id" {
  description = "The VPC ID for dependency"
}
