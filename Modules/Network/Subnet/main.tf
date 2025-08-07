resource "aws_subnet" "amp_private_subnet" {
  count             = length(var.aws_private_subnets)
  cidr_block        = element(var.aws_private_subnets, count.index)
  vpc_id            = var.aws_vpc_id
  availability_zone = element(data.aws_availability_zones.available.names, count.index)
  tags = {
    Name        = "private-subnet-${count.index + 1}"
    environment = "${var.server_environment}"
    contact     = var.contact
    application = var.application
    Network     = "private"
  }
  depends_on = [var.depends_on_vpc_id]
}

resource "aws_subnet" "amp_public_subnet" {
  count                   = length(var.aws_public_subnets)
  cidr_block              = element(var.aws_public_subnets, count.index)
  vpc_id                  = var.aws_vpc_id
  availability_zone       = element(data.aws_availability_zones.available.names, count.index)
  map_public_ip_on_launch = true
  tags = {
    Name        = "public-subnet-${count.index + 1}"
    environment = "${var.server_environment}"
    contact     = var.contact
    application = var.application
    Network     = "public"
  }
  depends_on = [var.depends_on_vpc_id]
}



