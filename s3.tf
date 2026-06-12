# S3 Buckets for Application Data

# Production data bucket - managed by Terraform
resource "aws_s3_bucket" "app_data_prod" {
  bucket = "my-app-data-prod"  # This matches CloudTrail event ct-002
  
  tags = {
    Name        = "my-app-data-prod"
    Environment = "prod"
    Purpose     = "Application data storage"
    Owner       = "platform-team@company.com"
  }
}

resource "aws_s3_bucket_versioning" "app_data_prod" {
  bucket = aws_s3_bucket.app_data_prod.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "app_data_prod" {
  bucket = aws_s3_bucket.app_data_prod.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Staging data bucket
resource "aws_s3_bucket" "app_data_staging" {
  bucket = "my-app-data-staging"
  
  tags = {
    Name        = "my-app-data-staging"
    Environment = "staging"
    Purpose     = "Staging data storage"
    Owner       = "platform-team@company.com"
  }
}