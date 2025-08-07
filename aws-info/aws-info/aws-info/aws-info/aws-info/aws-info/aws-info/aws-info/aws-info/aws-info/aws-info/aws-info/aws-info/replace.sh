#!/bin/sh

if [ -z "$1" ]; then
  echo "Error: No environment name provided."
  echo "Usage: $0 <environment_name>"
  exit 1
fi

environment_name=$1

#######################################################################################
#SUBSCRIPTION
#######################################################################################
sed -i 's/{AWS-ACCESS-KEY}/'"${access_key//\//\\/}"'/g' environments/${environment_name}/terraform.tfvars
sed -i 's/{AWS-SECRET-KEY}/'"${secret_key//\//\\/}"'/g' environments/${environment_name}/terraform.tfvars
sed -i 's/{AWS-REGION}/'"${region//\//\\/}"'/g' environments/${environment_name}/terraform.tfvars
sed -i 's/{AWS-ACCOUNT-ID}/'"${aws_account_id//\//\\/}"'/g' environments/${environment_name}/terraform.tfvars

#######################################################################################
#Existing Bucket To Store .tfstate file of Terraform Code
#######################################################################################
sed -i 's/{EXISTING-S3-BUCKET-NAME}/'"${existing_bucket_name//\//\\/}"'/g' environments/${environment_name}/terraform.tfvars

#######################################################################################
#RDS Postgres Database
#######################################################################################
sed -i 's/{DB-PASSWORD}/'"${db_password//\//\\/}"'/g' environments/${environment_name}/terraform.tfvars
sed -i 's/{DB-USERNAME}/'"${db_username//\//\\/}"'/g' environments/${environment_name}/terraform.tfvars