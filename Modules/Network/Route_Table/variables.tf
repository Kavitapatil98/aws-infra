variable "aws_internet_gateway_id" {
  description = "ID of the specific Internet Gateway"
  type        = string
}
variable "aws_vpc_id" {
  description = "The ID of the VPC"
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

variable "aws_nat_gateway_id" {
  description = "The ID of the NAT Gateway"

}
variable "depends_on_vpc_id" {
  description = "The VPC ID for dependency"

}
variable "contact" {
  description = "Support contact information"
}

variable "application" {
  description = "The name of the application the resource is deployed for"
}