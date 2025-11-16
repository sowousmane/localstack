resource "aws_lambda_function" "file_processor" {
  function_name = "fileProcessor"
  handler       = "file_processor.lambda_handler"
  runtime       = "python3.10"
  role          = aws_iam_role.lambda_role.arn
  s3_bucket     = aws_s3_bucket.bucket.bucket
  s3_key        = aws_s3_object.code_zip.key
}

resource "aws_lambda_function" "status_api" {
  function_name = "statusAPI"
  handler       = "status_api.lambda_handler"
  runtime       = "python3.10"
  role          = aws_iam_role.lambda_role.arn
  s3_bucket     = aws_s3_bucket.bucket.bucket
  s3_key        = aws_s3_object.code_zip.key
}

resource "aws_lambda_function" "heartbeat" {
  function_name = "heartbeat"
  handler       = "heartbeat.lambda_handler"
  runtime       = "python3.10"
  role          = aws_iam_role.lambda_role.arn
  s3_bucket     = aws_s3_bucket.bucket.bucket
  s3_key        = aws_s3_object.code_zip.key
}
