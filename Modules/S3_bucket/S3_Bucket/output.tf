output "bucket_name_backend" {
  value = "${aws_s3_bucket.amp_s3_backend_bucket.id}"
}

output "s3_bucket_arn_backend" {
  description = "The ARN of the created S3 bucket"
  value       = "${aws_s3_bucket.amp_s3_backend_bucket.arn}"
}

output "s3_bucket_id_backend" {
  value = "${aws_s3_bucket.amp_s3_backend_bucket.id}"
}

output "bucket_regional_domain_name_backend" {
  value = "${aws_s3_bucket.amp_s3_backend_bucket.bucket_regional_domain_name }"
}

output "bucket_domain_name_backend" {
  value = "${aws_s3_bucket.amp_s3_backend_bucket.bucket_domain_name }"
}