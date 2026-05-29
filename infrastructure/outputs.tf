##############################################
# Networking Outputs
##############################################

output "vpc_id" {
  description = "VPC ID"
  value       = module.networking.vpc_id
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = module.networking.public_subnet_id
}

output "private_subnet_id" {
  description = "Private subnet ID"
  value       = module.networking.private_subnet_id
}

##############################################
# RDS Outputs
##############################################

output "rds_endpoint" {
  description = "RDS PostgreSQL endpoint"
  value       = module.rds.db_endpoint
}

##############################################
# S3 Outputs
##############################################

output "geojson_bucket_name" {
  description = "GeoJSON S3 bucket name"
  value       = module.s3.geojson_bucket_name
}

output "geojson_bucket_arn" {
  description = "GeoJSON S3 bucket ARN"
  value       = module.s3.geojson_bucket_arn
}

##############################################
# Lambda Outputs
##############################################

output "lambda_name" {
  description = "Lambda function name"
  value       = module.lambda.lambda_name
}

output "lambda_arn" {
  description = "Lambda function ARN"
  value       = module.lambda.lambda_arn
}

##############################################
# ECR Outputs
##############################################

output "ecr_repository_url" {
  description = "ECR repository URL"
  value       = module.ecr.repository_url
}

##############################################
# Application Outputs
##############################################

output "app_image_tag" {
  description = "Docker image tag for the GeoJSON processor"
  value       = var.app_image_tag
}

##############################################
# GDAL Microservice Outputs
##############################################

output "gdal_image_tag" {
  description = "Docker image tag for GDAL microservice"
  value       = var.gdal_image_tag
}

##############################################
# WordPress Outputs
##############################################

output "wordpress_public_ip" {
  description = "Public IP of the WordPress EC2 instance"
  value       = module.wordpress.public_ip
}
