output "s3_bucket" {
  value = aws_s3_bucket.bucket.bucket
}

output "lambda_file_processor" {
  value = aws_lambda_function.file_processor.arn
}

output "lambda_status_api" {
  value = aws_lambda_function.status_api.arn
}

output "lambda_heartbeat" {
  value = aws_lambda_function.heartbeat.arn
}

output "api_url" {
  value = aws_api_gateway_rest_api.api.execution_arn
}
