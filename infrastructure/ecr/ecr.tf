##############################################
# ECR Repository for GeoPandas Application
##############################################

resource "aws_ecr_repository" "geopandas_app" {
  name                 = "${var.project_name}-geopandas-app"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Name = "${var.project_name}-geopandas-app"
  }
}

##############################################
# Outputs
##############################################

output "repository_url" {
  description = "ECR repository URL"
  value       = aws_ecr_repository.geopandas_app.repository_url
}

output "repository_arn" {
  description = "ECR repository ARN"
  value       = aws_ecr_repository.geopandas_app.arn
}
