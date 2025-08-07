variable "vpc_cidr" {
  description = "The IPv4 CIDR block for the VPC"
  type        = string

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
variable "contact" {
  description = "Support contact information"
}
variable "application" {
  description = "The name of the application the resource is deployed for"
}
