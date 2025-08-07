output "aws_security_group_ec2_services_ID_output" {
  description = "The ID of security group"
  value       = aws_security_group.amp_ec2_services_securitygroup.id
}

output "aws_security_group_gateway_ID_output" {
  description = "The ID of security group"
  value       = aws_security_group.amp_gateway_securitygroup.id
}

output "aws_security_group_load_balancer_ID_output" {
  value = aws_security_group.amp_load_balancer_securitygroup.id
}

output "aws_security_group_rds_ID_output" {
  description = "The ID of security group"
  value       = aws_security_group.amp_rds_securitygroup.id
}

output "aws_security_group_lambda_ID_output" {
  value = aws_security_group.amp_lambda_securitygroup.id
}

output "bastion_security_group_id_output" {
  value = aws_security_group.bastion_sg.id
}