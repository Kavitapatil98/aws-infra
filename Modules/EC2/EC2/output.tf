output "instance_public_ips" {
  value = aws_instance.amp_ec2instance[*].public_ip
}

output "instance_public_dns" {
  value = aws_instance.amp_ec2instance[*].public_dns
}

output "amp_ec2instance_id_output" {
  value = aws_instance.amp_ec2instance[*].id
}

output "instance_private_ips" {
  value = aws_instance.amp_ec2instance[*].private_ip
}