data "aws_region" "current" {}

data "aws_caller_identity" "current" {}

resource "aws_iam_role" "ec2_iam_role" {
  name = "${var.proj_and_env_name}-ec2-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Principal = {
          Service = "ec2.amazonaws.com"
        },
        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_policy_attachment" "ec2_cw_attachment" {
  name       = "${var.proj_and_env_name}-ec2-policy"
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchLogsReadOnlyAccess"
  roles      = [aws_iam_role.ec2_iam_role.name]
}

resource "aws_iam_policy_attachment" "ec2_cw_agent_attachment" {
  name       = "${var.proj_and_env_name}-ec2-policy"
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
  roles      = [aws_iam_role.ec2_iam_role.name]
}

resource "aws_iam_policy_attachment" "ec2_ssm_attachment" {
  name       = "${var.proj_and_env_name}-ec2-policy"
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  roles      = [aws_iam_role.ec2_iam_role.name]
}

# Associate the IAM role with the EC2 instance
resource "aws_iam_instance_profile" "ec2_instance_profile" {
  name = "${var.proj_and_env_name}-ec2-instance-profile"
  role = aws_iam_role.ec2_iam_role.name
}