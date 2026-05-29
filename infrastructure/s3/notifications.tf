##############################################
# S3 → Lambda Trigger
##############################################

resource "aws_s3_bucket_notification" "geojson_trigger" {
  bucket = aws_s3_bucket.geojson_bucket.id

  lambda_function {
    lambda_function_arn = var.lambda_arn
    events              = ["s3:ObjectCreated:*"]
    filter_prefix       = "incoming/"
    filter_suffix       = ".geojson"
  }

  depends_on = [
    aws_lambda_permission.allow_s3_invoke
  ]
}

##############################################
# Allow S3 to invoke Lambda
##############################################

resource "aws_lambda_permission" "allow_s3_invoke" {
  statement_id  = "AllowS3Invoke"
  action        = "lambda:InvokeFunction"
  function_name = var.lambda_name
  principal     = "s3.amazonaws.com"
  source_arn    = aws_s3_bucket.geojson_bucket.arn
}
