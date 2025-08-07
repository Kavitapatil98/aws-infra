resource "aws_s3_bucket" "amp_s3_backend_bucket" {
  bucket        = var.bucket_name
  force_destroy = true
}

resource "aws_s3_bucket_ownership_controls" "amp_s3_backend_bucket_ownership" {
  bucket = aws_s3_bucket.amp_s3_backend_bucket.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }

}

resource "aws_s3_bucket_acl" "amp_s3_backend_bucket_acl" {
  depends_on = [aws_s3_bucket_ownership_controls.amp_s3_backend_bucket_ownership]

  bucket = aws_s3_bucket.amp_s3_backend_bucket.id
  acl    = "private"

}

resource "aws_s3_bucket_versioning" "amp_s3_backend_bucket_versioning" {
  bucket = aws_s3_bucket.amp_s3_backend_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Enable bucket logging for access logs
resource "aws_s3_bucket_logging" "bucket_logging" {
  target_bucket = var.bucket_name
  target_prefix = var.logs_name
  bucket        = aws_s3_bucket.amp_s3_backend_bucket.id

  depends_on = [aws_s3_bucket.amp_s3_backend_bucket]
}

resource "aws_s3_bucket_cors_configuration" "amp_s3_cors_config" {
  bucket = aws_s3_bucket.amp_s3_backend_bucket.id
  cors_rule {
    allowed_headers = ["*"]
    allowed_methods = ["HEAD", "GET"]
    allowed_origins = ["*"]
  }
}
