output "ecr_repository_url" {
  description = "URL of the created ECR repository"
  value       = "${aws_ecr_repository.amp_ecr_repo.repository_url}"
}