resource "aws_security_group" "amp_rds_securitygroup" {
  name        = "${var.project_name}-${var.project_environment_name}-rds-security-group"
  description = "Allow TLS inbound traffic"
  vpc_id      = var.aws_vpc_id
  tags = {
    Name = "${var.project_name}-${var.project_environment_name}-rds-security-group-"
  }
  dynamic "ingress" {
    for_each = [5432]
    iterator = port

    content {
      description = "Allow Access to RDS Postgres"
      from_port   = port.value
      to_port     = port.value
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  depends_on = [var.depends_on_vpc_id]
}

resource "aws_security_group" "amp_lambda_securitygroup" {
  name   = "${var.project_name}-${var.project_environment_name}-lambda-security-group"
  vpc_id = var.aws_vpc_id


  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  depends_on = [var.depends_on_vpc_id]
}

resource "aws_security_group" "amp_load_balancer_securitygroup" {
  name        = "${var.project_name}-${var.project_environment_name}-load-balancer-sg"
  description = "Allow TLS inbound traffic"
  vpc_id      = var.aws_vpc_id
  tags = {
    Name = "${var.project_name}-${var.project_environment_name}-load-balancer-security-group-"
  }
  dynamic "ingress" {
    for_each = [80, 443]
    iterator = port

    content {
      description = "Allow Access to the HTTP and HTTPS"
      from_port   = port.value
      to_port     = port.value
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  depends_on = [var.depends_on_vpc_id]
}


resource "aws_security_group" "bastion_sg" {
  name = "${var.project_name}-${var.project_environment_name}-bastion-sg"
  vpc_id =var.aws_vpc_id
  dynamic "ingress" {
    for_each = [22]
    iterator = port

    content {
      description = "Allow Access to the SSH"
      from_port   = port.value
      to_port     = port.value
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"] # # Replace with your IP address or prefix list
    }
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "${var.project_name}-${var.project_environment_name}-bastion-sg"
  }
}