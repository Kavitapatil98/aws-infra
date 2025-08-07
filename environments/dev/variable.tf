#######################################################################################
#PROJECT INFO and CREDS
#######################################################################################
variable "access_key" {
  description = "Access key ID for the AWS account"
}

variable "secret_key" {
  description = "Secret access key for the AWS account"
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

variable "resource_category" {
  description = "Name of the Resource Catogory"
}

variable "region" {
  description = "Name of the region"
}

variable "aws_account_id" {
  description = "AWS Account Id"
}

variable "proj_and_env_name" {
  description = "Project Name and Project Env Name"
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

#######################################################################################
#Virtual Private Cloud (VPC)
#######################################################################################
variable "vpc_cidr" {
  description = "The IPv4 CIDR block for the VPC"
  type        = string

}
#######################################################################################
##Subnet
#######################################################################################

variable "aws_private_subnets" {
  type = list(string)
}
variable "aws_public_subnets" {
  type = list(string)
}

#######################################################################################
##EC2
#######################################################################################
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

variable "ec2_private_key" {
  description = "EC2 Private Key"
}

variable "ec2_public_key" {
  description = "EC2 Public Key"
}

variable "ec2_key_name" {
  description = "Desired name of AWS key pair"
}

#######################################################################################
#Simple Storage Service(S3 bucket)
#######################################################################################

variable "bucket_name" {
  description = "Name for the S3 bucket"
  type        = string
}

variable "logs_name" {
  description = "Name of the logs"
}

#######################################################################################
#Elastic Container Registry 
#######################################################################################
variable "ecr_repository_name" {
  description = "The name of the ECR repository"
  type        = string
}

###########################################################################################
#RDS Postgres Database
###########################################################################################

variable "db_subnet_group_name" {
  description = "Name of DB subnet group"
}

variable "allocated_storage" {
  description = "The amount of storage to allocate for the RDS instance (in GB)."
}

variable "storage_type" {
  description = "The type of storage (e.g., gp2, standard) for the RDS instance."
}

variable "engine_version" {
  description = "PostgreSQL engine version."
}

variable "instance_type" {
  description = "AWS instance type for the RDS instance."
}

variable "db_name" {
  description = "Name of the PostgreSQL database."
}

variable "db_username" {
  description = "Username for the PostgreSQL database."
}

variable "db_password" {
  description = "Password for the PostgreSQL database."
}

variable "parameter_group_name" {
  description = "Name of the database parameter group."
}

variable "backup_retention_period" {
  description = "The days to retain backups for."
}

variable "db_name_identifier" {
  description = "Name of the PostgreSQL database identifier."
}