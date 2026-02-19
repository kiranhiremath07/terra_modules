resource "aws_s3_bucket" "Kiran_backend_bucket" {
    bucket = var.bucket_name

}

resource "aws_s3_bucket_versioning" "Kiran_backend_bucket_versioning" {

    bucket = aws_s3_bucket.Kiran_backend_bucket.id
    versioning_configuration {
        status = "Enabled"
    }
  
}

resource "aws_s3_bucket_server_side_encryption_configuration" "Kiran_encryption" {
    bucket = aws_s3_bucket.Kiran_backend_bucket.id

    rule {
        apply_server_side_encryption_by_default {
            sse_algorithm = "AES256"
        }
    }
  
}