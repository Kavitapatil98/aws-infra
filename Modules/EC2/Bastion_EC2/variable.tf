variable "ec2_ami_id" {
  description = "Amazon Machine Image ID"
}

variable "aws_public_subnet_id" {
  description = "The ID of the public subnet"
}

variable "security_group_ids" {
  description = "List of security group names to associate with"
}

variable "amp_key_id" {
  description = "Private Key ID"
}

variable "project_name" {
  description = "Name of the project"
}

variable "project_environment_name" {
  description = "Name of the project environement eg.test/dev/prod"
}

# variable "description" {
#   description = "Description of Ec2 instance tag"
#   default = "This EC2 instance acts as a bastion host, providing secure access to internal resources within the VPC. It is configured to only allow SSH access from trusted IP addresses, and all access to other internal instances must go through this bastion host. The instance is part of the ${var.project_name} project and is used in the ${var.project_environment_name} environment."
# }

# variable "purpose" {
#   description = "Purpose of this EC2 Instance"
#   default = "Secure access to internal resources"
# }