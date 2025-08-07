output "ssm_run_remote_script_arn" {
  value = aws_ssm_document.run_remote_script.arn
}

output "ssm_copy_files_documents_arn" {
  value = aws_ssm_document.copy_files_documents.arn
}


output "ssm_run_remote_script_name" {
  value = aws_ssm_document.run_remote_script.id
}

output "ssm_copy_files_documents_name" {
  value = aws_ssm_document.copy_files_documents.id
}