resource "aws_instance" "bastion_ec2_instance" {
  ami                         = var.ec2_ami_id
  instance_type               = "t3.small"
  subnet_id                   = element(var.aws_public_subnet_id, 1)
  vpc_security_group_ids      = var.security_group_ids
  associate_public_ip_address = true
  key_name                    = var.amp_key_id
  depends_on                  = [var.security_group_ids, var.amp_key_id, var.aws_public_subnet_id]

  tags = {
    Name        = "${var.project_name}-${var.project_environment_name}-bastion-ec2-instance"
    purpose     = "Secure access to internal resources"
    description = "This EC2 instance acts as a bastion host, providing secure access to internal resources within the VPC"
  }
}


# Create Elastic IPs
resource "aws_eip" "bastion_eip" {
  instance = aws_instance.bastion_ec2_instance.id
  domain   = "vpc"
  tags = {
    Name = "eip-consul-${var.project_environment_name}"
  }

  depends_on = [aws_instance.bastion_ec2_instance]
}
