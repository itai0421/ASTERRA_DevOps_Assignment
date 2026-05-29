##############################################
# S3 Bucket for GeoJSON ingestion
##############################################

resource "aws_s3_bucket" "geojson_bucket" {
  bucket = "${var.project_name}-geojson-input"

  tags = {
    Name = "${var.project_name}-geojson-input"
  }
}

resource "aws_s3_bucket_acl" "geojson_acl" {
  bucket = aws_s3_bucket.geojson_bucket.id
  acl    = "private"
}

##############################################
# Block all public access
##############################################

resource "aws_s3_bucket_public_access_block" "geojson_block" {
  bucket                  = aws_s3_bucket.geojson_bucket.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

##############################################
# Outputs
##############################################

output "geojson_bucket_name" {
  value = aws_s3_bucket.geojson_bucket.bucket
}

output "geojson_bucket_arn" {
  value = aws_s3_bucket.geojson_bucket.arn
}
