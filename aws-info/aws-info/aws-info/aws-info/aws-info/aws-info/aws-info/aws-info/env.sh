#######################################################################################
#SUBSCRIPTION
#######################################################################################
export access_key=${AWS_ACCESS_KEY_ID}
export secret_key=${AWS_SECRET_ACCESS_KEY}
export region=${AWS_DEFAULT_REGION}
export aws_account_id=${AWS_ACCOUNT_ID}

#######################################################################################
#Existing Bucket To Store .tfstate file of Terraform Code
#######################################################################################
export existing_bucket_name=${AWS_BUCKET_NAME}

#######################################################################################
#RDS Postgres Database
#######################################################################################
export db_username=${DB_USERNAME}
export db_password=${DB_PASSWORD}