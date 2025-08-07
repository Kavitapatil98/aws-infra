terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  # # Replace with your s3 bucket and name of the project and env .
  # backend "s3" {
  #   bucket = "terraform-tf-state-bucket"
  #   key    = "kamp-terraform-infra/testing-infra.tfstate"
  #   region = "ap-south-1"
  # }
}

#Provision resources via Aws CLI
provider "aws" {
  region     = var.region
  access_key = var.access_key
  secret_key = var.secret_key

  # Add default tags for the resources
  default_tags {
    tags = local.common_tags
  }
}
