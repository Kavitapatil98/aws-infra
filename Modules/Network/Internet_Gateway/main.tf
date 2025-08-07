resource "aws_internet_gateway" "amp_igw" {
  vpc_id = var.aws_vpc_id

  tags = {
    Name        = "igw-${var.project_name}-${var.project_environment_name}"
    environment = "${var.server_environment}"
    contact     = var.contact
    application = var.application
  }
  depends_on = [var.depends_on_vpc_id]
}
