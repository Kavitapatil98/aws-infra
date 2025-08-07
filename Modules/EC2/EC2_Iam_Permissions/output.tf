output "ec2_iam_instance_profile_arn" {
  description = "The ARN of the IAM instance profile"
  value       = aws_iam_instance_profile.ec2_instance_profile.arn
}

output "ec2_iam_instance_profile_name" {
  description = "The ARN of the IAM instance profile"
  value       = aws_iam_instance_profile.ec2_instance_profile.name
}