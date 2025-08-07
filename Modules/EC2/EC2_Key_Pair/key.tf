############################# key pair for EC2 #############################
resource "tls_private_key" "tls" {
  algorithm = "RSA"
  rsa_bits  = var.rsa_bits
}

resource "aws_key_pair" "aws_key_pair" {
  key_name   = var.key_name
  public_key = tls_private_key.tls.public_key_openssh
}

############################# Storing Pem Key in Secret Manager #############################
resource "aws_secretsmanager_secret" "private_key_secret" {
  name                    = "${var.proj_and_env_name}-private-key"
  description             = "RSA private key for ${var.server_environment}"
  recovery_window_in_days = 0 # This cancels the scheduled deletion

  lifecycle {
    ignore_changes = [name, description]
  }
}

resource "aws_secretsmanager_secret_version" "private_key_version" {
  secret_id     = aws_secretsmanager_secret.private_key_secret.id
  secret_string = tls_private_key.tls.private_key_pem

  lifecycle {
    ignore_changes = [secret_string]
  }
}