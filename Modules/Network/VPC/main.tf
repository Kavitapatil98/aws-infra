# Create VPC
resource "aws_vpc" "amp_vpc" {
  cidr_block = var.vpc_cidr
  tags = {
    Name        = "vpc-${var.project_name}-${var.project_environment_name}"
    environment = "${var.server_environment}"
    contact     = var.contact
    application = var.application
  }
  enable_dns_support   = true
  enable_dns_hostnames = true
}
