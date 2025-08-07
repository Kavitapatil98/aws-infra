resource "aws_route_table" "public_rt" {
  vpc_id = var.aws_vpc_id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = var.aws_internet_gateway_id
  }
  tags = {
    Name        = "${var.project_name}-${var.project_environment_name}-public-route-table"
    environment = "${var.server_environment}"
    contact     = var.contact
    application = var.application
  }
  depends_on = [var.depends_on_vpc_id , var.aws_internet_gateway_id]
}

resource "aws_route_table" "private_rt" {
  vpc_id = var.aws_vpc_id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = var.aws_nat_gateway_id
  }
  tags = {
    Name        = "${var.project_name}-${var.project_environment_name}-private-route-table"
    environment = "${var.server_environment}"
    contact     = var.contact
    application = var.application
  }
  depends_on = [var.depends_on_vpc_id,var.aws_nat_gateway_id]
}


