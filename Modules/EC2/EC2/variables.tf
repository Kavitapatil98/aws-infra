variable "ec2_ami_id" {
  description = "Amazon Machine Image ID"
}
variable "ec2_instance_types" {
  description = "Instance type to use for the instance. Example.nano,medium,large etc..]"
  type        = list(string)
}
variable "ec2_instance_count" {
  description = "Number of EC2 instances"
}
variable "ec2_root_volume_size" {
  description = "Root Volume Size Of Instance"
  type        = number
}
variable "ec2_ebs_volume_size" {
  description = "EBS Volume Size Of Instance"
  type        = number
}
variable "ec2_ebs_block_partition_name" {
  default = "Additional EBS block devices to attach to the instance."
}
variable "subnet_id" {
  description = "The ID of the (public or private) subnet"
}
variable "security_group_ids" {
  description = "List of security group names to associate with"
}
variable "key_name" {
  description = "Desired name of AWS key pair"
}

variable "project_name" {
  description = "Name of the project"
}

variable "project_environment_name" {
  description = "Name of the project environement eg.test/dev/prod"
}

variable "proj_and_env_name" {
  description = "Project Name and Project Env Name"
}

# variable "existing_bucket_name" {
#   description = "Existing bucket name"
# }

variable "rsa_bits" {
  type    = number
  default = 4096
}

variable "contact" {
  description = "Support contact information"
}

variable "env" {
  description = "The environment the resource is deployed for"
}

variable "application" {
  description = "The name of the application the resource is deployed for"
}

variable "server_environment" {
  description = "The name of the environment in which the resources are created"
}

variable "region" {
  description = "Name of the region"
}

variable "aws_account_id" {
  description = "AWS Account Id"
}

variable "lambda_execution_role_arn" {
  description = "Lambda Execution Role Arn"
}

variable "run_remote_script_name" {
  description = "Ssm Doc to run prerequisites on EC2 Instances"
}

variable "depends_run_remote_script" {
  description = "Depends on Run Remote Script SSM Doc"
}


variable "ec2_iam_instance_profile_arn" {
  description = "value"
}


variable "amp_key_id" {
  description = "Private Key ID"
}

variable "is_associate_public_ip_address" {
  description = "Specifies whether to associate a public IP address with instances launched in a subnet."
  type        = bool
}
