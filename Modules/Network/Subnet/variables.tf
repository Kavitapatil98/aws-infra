variable "aws_private_subnets" {
  type = list(string)

}
variable "aws_public_subnets" {
  type = list(string)

}

variable "depends_on_vpc_id" {
  description = "The VPC ID for dependency"

}

variable "server_environment" {
  description = "The name of the environment in which the resources are created"
}

variable "aws_vpc_id" {
  description = "The ID of the VPC"

}
variable "contact" {
  description = "Support contact information"
}
variable "application" {
  description = "The name of the application the resource is deployed for"
}
