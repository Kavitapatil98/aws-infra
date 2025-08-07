#######################################################################################
#SUBSCRIPTION
#######################################################################################
access_key     = "{AWS-ACCESS-KEY}"
secret_key     = "{AWS-SECRET-KEY}"
region         = "{AWS-REGION}"
aws_account_id = "{AWS-ACCOUNT-ID}"

#######################################################################################
#PROJECT INFO
#######################################################################################
server_environment       = "dev infrastructure"
project_name             = "myproject"
project_environment_name = "dev"
resource_category        = "infra"
proj_and_env_name        = "myproject-dev"
contact                  = "abc@gmail.com"
env                      = "dev"
application              = "myproject-application" 

#######################################################################################
#Virtual Private Cloud (VPC)
#######################################################################################
vpc_cidr = "192.168.0.0/24"

#######################################################################################
#Subnet
#######################################################################################
aws_private_subnets = ["192.168.0.0/26","192.168.0.64/26"]
aws_public_subnets  = ["192.168.0.128/26","192.168.0.192/26"]

#######################################################################################
#Simple Storage Service(S3 bucket)
#######################################################################################
bucket_name         = "myproject-dev-frontend-bucket-sbbb"
logs_name           = "Logs/"


#######################################################################################
#Elastic Container Registry 
#######################################################################################
ecr_repository_name = "myprojectecrdev"

#######################################################################################
#EC2
#######################################################################################
ec2_ami_id                   = "ami-0287a05f0ef0e9d9a"
ec2_instance_types           = ["t2.small"]
ec2_instance_count           = "1"
ec2_root_volume_size         = "80"
ec2_ebs_volume_size          = "40"
ec2_ebs_block_partition_name = "/dev/sdb"
ec2_private_key              = "myproject-dev.pem"
ec2_public_key               = "myproject-dev.pub"
ec2_key_name                 = "myproject-dev"

#######################################################################################
#RDS Postgres Database
######################################################################################
allocated_storage       = "32"
storage_type            = "gp2"
engine_version          = "12"
instance_type           = "db.m5.large"
db_name                 = "myprojectdevdb"
db_username             = "{DB-USERNAME}"
db_password             = "{DB-PASSWORD}"
parameter_group_name    = "myproject-dev-pg"
backup_retention_period = "7"
db_subnet_group_name    = "db_subnet_group"
db_name_identifier      = "myproject-dev-db"