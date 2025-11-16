resource "aws_s3_bucket" "bucket" {
  bucket = var.s3_bucket_name
}

resource "aws_s3_object" "code_zip" {
  bucket = aws_s3_bucket.bucket.bucket
  key    = "code.zip"
  source = var.lambda_code_path
}
