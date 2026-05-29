##############################################
# Lambda Function – GeoJSON Processor
##############################################

resource "aws_lambda_function" "geojson_processor" {
  function_name = "${var.project_name}-geojson-processor"

  role          = var.lambda_role_arn
  handler       = "app.lambda_handler"
  runtime       = "python3.11"
  timeout       = 30

  filename         = "${path.module}/lambda.zip"
  source_code_hash = filebase64sha256("${path.module}/lambda.zip")

  environment {
    variables = {
      DB_HOST = var.db_endpoint
      DB_USER = var.db_username
      DB_PASS = var.db_password
      DB_NAME = "postgres"
    }
  }

  tags = {
    Name = "${var.project_name}-lambda"
  }
}

##############################################
# Outputs
##############################################

output "lambda_arn" {
  value = aws_lambda_function.geojson_processor.arn
}

output "lambda_name" {
  value = aws_lambda_function.geojson_processor.function_name
}
