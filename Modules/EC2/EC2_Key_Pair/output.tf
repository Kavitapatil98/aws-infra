output "private_key" {
  value     = tls_private_key.tls.private_key_pem
  sensitive = true
}

output "public_key" {
  value = tls_private_key.tls.public_key_pem
}

output "amp_key_id_output" {
  value = aws_key_pair.aws_key_pair.id
}
