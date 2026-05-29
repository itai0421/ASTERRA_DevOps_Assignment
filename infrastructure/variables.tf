##############################################
# Global Project Settings
##############################################

variable "project_name" {
  description = "Prefix for all project resources"
  type        = string
  default     = "asterra-devops"
}

variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
  default     = "us-east-1"
}

##############################################
# Networking
##############################################

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR for public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR for private subnet"
  type        = string
  default     = "10.0.2.0/24"
}

##############################################
# RDS / PostGIS
##############################################

variable "db_username" {
  description = "Master username for RDS"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Master password for RDS"
  type        = string
  sensitive   = true
}

variable "db_instance_class" {
  description = "RDS instance size"
  type        = string
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  description = "RDS storage size in GB"
  type        = number
  default     = 20
}

variable "rds_sg_id" {
  description = "Security group ID for RDS"
  type        = string
}

variable "private_subnet_id" {
  description = "Private subnet ID for RDS"
  type        = string
}

##############################################
# S3
##############################################

variable "s3_bucket_arn" {
  description = "ARN of the GeoJSON S3 bucket"
  type        = string
}

variable "s3_bucket_name" {
  description = "Name of the GeoJSON S3 bucket"
  type        = string
}

##############################################
# Lambda
##############################################

variable "lambda_role_arn" {
  description = "IAM role ARN for Lambda"
  type        = string
}

variable "lambda_name" {
  description = "Lambda function name"
  type        = string
}

variable "lambda_arn" {
  description = "Lambda function ARN"
  type        = string
}

variable "db_endpoint" {
  description = "RDS endpoint for Lambda"
  type        = string
}

##############################################
# ECR
##############################################

variable "ecr_repo_name" {
  description = "ECR repository name"
  type        = string
  default     = "geopandas-app"
}

##############################################
# Application (Docker)
##############################################

variable "app_image_tag" {
  description = "Docker image tag for the GeoJSON processor"
  type        = string
  default     = "latest"
}

##############################################
# GDAL Microservice
##############################################

variable "gdal_image_tag" {
  description = "Docker image tag for GDAL microservice"
  type        = string
  default     = "latest"
}

variable "private_services_sg_id" {
  description = "Security group for private services"
  type        = string
}

##############################################
# WordPress Public Service
##############################################

variable "public_web_sg_id" {
  description = "Security group for public WordPress"
  type        = string
}

variable "key_pair_name" {
  description = "EC2 key pair name"
  type        = string
  default     = "my-key"
}
