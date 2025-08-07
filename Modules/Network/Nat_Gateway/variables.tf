variable "aws_public_subnets_id" {
  description = "ID Of Public Subnet"
}
variable "project_name" {
  description = "Name of the project"
}
variable "project_environment_name" {
  description = "Name of the project environement eg.test/dev/prod"
}
variable "server_environment" {
  description = "The name of the environment in which the resources are created"
}
variable "depends_on_public_subnet_id" {
  description = "The PUBLIC SUBNET ID for dependency"
}
variable "contact" {
  description = "Support contact information"
}

variable "application" {
  description = "The name of the application the resource is deployed for"
}