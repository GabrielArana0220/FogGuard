
resource "aws_s3_bucket" "weather" {
  bucket = var.bucket_name

  tags = merge(var.tags, {
    Name = var.bucket_name
  })
}

resource "aws_s3_bucket_public_access_block" "weather" {
  bucket = aws_s3_bucket.weather.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "weather" {
  bucket = aws_s3_bucket.weather.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_versioning" "weather" {
  bucket = aws_s3_bucket.weather.id

  versioning_configuration {
    status = "Enabled"
  }
}
