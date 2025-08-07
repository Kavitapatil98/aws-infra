resource "aws_eip" "nat" {
  domain = "vpc"
  tags = {
    Name        = "ngw-eip-${var.project_name}-${var.project_environment_name}"
    environment = "${var.server_environment}"
    contact     = var.contact
    application = var.application

  }

}

resource "aws_nat_gateway" "ngw" {
  allocation_id = aws_eip.nat.id
  subnet_id     = element(var.aws_public_subnets_id, 1)

  tags = {
    Name        = "ngw-${var.project_name}-${var.project_environment_name}"
    environment = "${var.server_environment}"
    contact     = var.contact
    application = var.application
  }
}
