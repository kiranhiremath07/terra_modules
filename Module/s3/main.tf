resource "aws_s3_bucket" "my_bucket" {
  bucket = var.bucket_name  # MUST be globally unique

  tags = {
    Name        = "Kiran-Terraform-Bucket"
    Environment = "Dev"
  }
}

resource "aws_s3_bucket_versioning" "example" {
    bucket = aws_s3_bucket.backend_bucket.id
    versioning_configuration {
      status = "Enabled"
    }
  
}

resource "aws_s3_bucket_server_side_encryption_configuration" "example" {
    bucket = aws_s3_bucket.backend_bucket.id
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  
}