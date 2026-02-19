# # resource "aws_s3_bucket" "my_bucket" {
# #   bucket = var.bucket_name  # MUST be globally unique

# #   tags = {
# #     Name        = "Kiran-Terraform-Bucket"
# #     Environment = "Dev"
# #   }
# # }

# # resource "aws_s3_bucket_versioning" "example" {
# #     bucket = aws_s3_bucket.backend_bucket.id
# #     versioning_configuration {
# #       status = "Enabled"
# #     }
  
# # }

# # resource "aws_s3_bucket_server_side_encryption_configuration" "example" {
# #     bucket = aws_s3_bucket.backend_bucket.id
# #     rule {
# #       apply_server_side_encryption_by_default {
# #         sse_algorithm = "AES256"
# #       }
# #     }
  
# # }
# #########################################3

# resource "aws_s3_bucket" "backend_s3" {
#     bucket = var.bucket_name
# }

# resource "aws_s3_bucket_versioning" "enable_versioning" {
#     bucket = aws_s3_bucket.backend_s3.id
#     versioning_configuration {
#       status = "Enabled"
#     }
# }

# resource "aws_s3_bucket_server_side_encryption_configuration" "enable_sse" {
#   bucket = aws_s3_bucket.backend_s3.id
#   rule {
#     apply_server_side_encryption_by_default {
#       sse_algorithm     = "AES256"
#     }
#   }
# }

##########################################################################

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