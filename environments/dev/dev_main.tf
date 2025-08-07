############################################################################################
#Virtual Private Cloud (VPC)
#######################################################################################
module "amp_vpc" {
  source                   = "../../Modules/Network/VPC"
  server_environment       = var.server_environment
  project_environment_name = var.project_environment_name
  project_name             = var.project_name
  vpc_cidr                 = var.vpc_cidr
  contact                  = var.contact
  application              = var.application
}

#######################################################################################
#Subnet
#######################################################################################
module "amp_subnets" {
  source              = "../../Modules/Network/Subnet"
  server_environment  = var.server_environment
  aws_private_subnets = var.aws_private_subnets
  aws_public_subnets  = var.aws_public_subnets
  aws_vpc_id          = module.amp_vpc.amp_vpc_id
  contact             = var.contact
  application         = var.application
  depends_on_vpc_id   = module.amp_vpc.amp_vpc_id
}


#######################################################################################
#Internet Gateway
#######################################################################################
module "amp_igw" {
  source                   = "../../Modules/Network/Internet_Gateway"
  aws_vpc_id               = module.amp_vpc.amp_vpc_id
  project_name             = var.project_name
  server_environment       = var.server_environment
  project_environment_name = var.project_environment_name
  contact                  = var.contact
  application              = var.application
  depends_on_vpc_id        = module.amp_vpc.amp_vpc_id
}

#######################################################################################
#Nat Gateway
#######################################r################################################
module "amp_nat_gateway" {
  source                      = "../../Modules/Network/Nat_Gateway"
  project_name                = var.project_name
  server_environment          = var.server_environment
  project_environment_name    = var.project_environment_name
  aws_public_subnets_id       = module.amp_subnets.public_subnet_id_output
  contact                     = var.contact
  application                 = var.application
  depends_on_public_subnet_id = module.amp_subnets.public_subnet_id_output
}

#######################################################################################
#Route Table
#######################################################################################
module "amp_route_table" {
  source                   = "../../Modules/Network/Route_Table"
  aws_vpc_id               = module.amp_vpc.amp_vpc_id
  aws_internet_gateway_id  = module.amp_igw.internet_iateway_output_ID
  aws_nat_gateway_id       = module.amp_nat_gateway.nat_gateway_ID_output
  project_name             = var.project_name
  server_environment       = var.server_environment
  project_environment_name = var.project_environment_name
  contact                  = var.contact
  application              = var.application
  depends_on_vpc_id        = module.amp_vpc.amp_vpc_id
}

#######################################################################################
#Route Table Association
#######################################################################################
module "amp_route_table_association" {
  source                       = "../../Modules/Network/Route_Table_Association"
  aws_public_route_table_id    = module.amp_route_table.aws_public_route_table_id_output
  aws_private_route_table_id   = module.amp_route_table.aws_private_route_table_id_output
  aws_public_subnet_id         = module.amp_subnets.public_subnet_id_output
  aws_private_subnet_id        = module.amp_subnets.private_subnet_id_output
  depends_on_private_subnet_id = module.amp_subnets.private_subnet_id_output
  depends_on_public_subnet_id  = module.amp_subnets.public_subnet_id_output
}

#######################################################################################
#Security Groups and Security Group Rules
#######################################################################################
module "amp_sg_and_sg_rules" {
  source                   = "../../Modules/Network/Security_Group"
  aws_vpc_id               = module.amp_vpc.amp_vpc_id
  project_name             = var.project_name
  server_environment       = var.server_environment
  project_environment_name = var.project_environment_name
  depends_on_vpc_id        = module.amp_vpc.amp_vpc_id
}

#######################################################################################
#System Manager - Configuration Management For EC2 Instances
#######################################################################################
module "amp_system_manager_doc" {
  source                   = "../../Modules/System_Manager/SSM_Documents"
  proj_and_env_name        = var.proj_and_env_name
}


# #######################################################################################
# #EC2 Key Pair (Pem Key)
# #######################################################################################

module "amp_ec2_key_pair" {
  source             = "../../Modules/EC2/EC2_Key_Pair"
  server_environment = var.server_environment
  key_name           = var.ec2_key_name
  proj_and_env_name  = var.proj_and_env_name
}

# #######################################################################################
# #EC2 Iam Permissions
# #######################################################################################

module "amp_ec2_iam_permissions" {
  source            = "../../Modules/EC2/EC2_Iam_Permissions"
  project_name      = var.project_name
  proj_and_env_name = var.proj_and_env_name
}


######################################################################################
#Bastion EC2 Instance (Public Subnet)
######################################################################################
module "bastion_ec2_instance" {
  source                   = "../../Modules/EC2/Bastion_EC2"
  project_name             = var.project_name
  project_environment_name = var.project_environment_name
  ec2_ami_id               = var.ec2_ami_id
  amp_key_id               = module.amp_ec2_key_pair.amp_key_id_output
  aws_public_subnet_id     = module.amp_subnets.public_subnet_id_output
  security_group_ids       = [module.amp_sg_and_sg_rules.bastion_security_group_id_output]
}

######################################################################################
# EC2 Instances 
######################################################################################
module "amp_ec2_instance" {
  source                         = "../../Modules/EC2/EC2"
  project_name                   = var.project_name
  project_environment_name       = var.project_environment_name
  region                         = var.region
  aws_account_id                 = var.aws_account_id
  is_associate_public_ip_address = false
  subnet_id                      = module.amp_subnets.private_subnet_id_output
  ec2_ami_id                     = var.ec2_ami_id
  ec2_instance_types             = var.ec2_instance_types
  ec2_instance_count             = var.ec2_instance_count
  ec2_root_volume_size           = var.ec2_root_volume_size
  ec2_ebs_volume_size            = var.ec2_ebs_volume_size
  ec2_ebs_block_partition_name   = var.ec2_ebs_block_partition_name
  security_group_ids             = [module.amp_sg_and_sg_rules.aws_security_group_ec2_services_ID_output, module.amp_sg_and_sg_rules.aws_security_group_gateway_ID_output, module.amp_sg_and_sg_rules.aws_security_group_rds_ID_output, module.amp_sg_and_sg_rules.bastion_security_group_id_output]
  key_name                       = var.ec2_key_name
  proj_and_env_name              = var.proj_and_env_name
  contact                        = var.contact
  env                            = var.env
  application                    = var.application
  server_environment             = var.server_environment
  ec2_iam_instance_profile_arn   = module.amp_ec2_iam_permissions.ec2_iam_instance_profile_name
  amp_key_id                     = module.amp_ec2_key_pair.amp_key_id_output
  lambda_execution_role_arn      = module.amp_lambda_iam_permissions.lambda_iam_role_arn
  depends_run_remote_script      = module.amp_system_manager_doc.ssm_run_remote_script_arn
  run_remote_script_name         = module.amp_system_manager_doc.ssm_run_remote_script_name
}

############################################################################################
#Simple Storage Service(S3 bucket)
############################################################################################

module "amp_s3_bucket" {
  source      = "../../Modules/S3_bucket/S3_Bucket"
  bucket_name = var.bucket_name
  logs_name   = var.logs_name
  contact     = var.contact
  env         = var.env
  application = var.application
}

############################################################################################
#ECR
############################################################################################
module "amp_ecr" {
  source              = "./Modules/ECR"
  ecr_repository_name = var.ecr_repository_name
}

#######################################################################################
#RDS Postgres Database(Private)
#######################################################################################

#RDS Postgres Database Subnet(Private)
module "amp_db_subnet_group" {
  source               = "../../Modules/Postgres/PG_Subnet"
  db_subnet_group_name = var.db_subnet_group_name
  subnet_id_output     = module.amp_subnets.private_subnet_id_output

  depends_on_subnet_id_output = [module.amp_subnets.private_subnet_id_output]

}

# #RDS Postgres Parameter Group
module "amp_db_parameter_group" {
  source               = "../../Modules/Postgres/PG_Parameter_Group"
  parameter_group_name = var.parameter_group_name

  depends_on = [module.amp_db_subnet_group]
}

#RDS Postgres Database(Private)
module "amp_postgres_db" {
  source                   = "../../Modules/Postgres"
  allocated_storage        = var.allocated_storage
  storage_type             = var.storage_type
  engine_version           = var.engine_version
  instance_type            = var.instance_type
  db_name                  = var.db_name
  db_username              = var.db_username
  db_password              = var.db_password
  postgres_public_access   = false
  parameter_group_name     = module.amp_db_parameter_group.parameter_group_id
  server_environment       = var.server_environment
  project_name             = var.project_name
  backup_retention_period  = var.backup_retention_period
  db_name_identifier       = var.db_name_identifier
  db_subnet_group_name     = var.db_subnet_group_name
  project_environment_name = var.project_environment_name
  security_group_ids       = [module.amp_sg_and_sg_rules.aws_security_group_rds_ID_output]

  depends_on_vpc_id             = module.amp_vpc.amp_vpc_id
  depends_on_db_subnet_group_id = module.amp_db_subnet_group.db_subnet_id
}