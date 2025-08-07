variable "server_environment" {
  description = "The name of the environment in which the resources are created"
}

variable "project_name" {
  description = "Name of the project"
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

variable "db_name_identifier" {
  description = "Name of the PostgreSQL database identifier."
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

variable "db_subnet_group_name" {
  description = "Name of DB subnet group"
}

variable "depends_on_vpc_id" {
  description = "Depends on VPC ID to create RDS Database"
}

variable "depends_on_db_subnet_group_id" {
  description = "Depends on DB subnet group id to create RDS Database"
}

variable "project_environment_name" {
  description = "Name of the project environement eg.test/dev/prod"
}

variable "security_group_ids" {
  #type    = list(string)
  description = "Dependency to create RDS Postgres Database."
}

variable "postgres_public_access" {
  description = "Public or Private"
  type = bool
}