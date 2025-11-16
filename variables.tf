variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "s3_bucket_name" {
  description = "Nom du bucket S3"
  type        = string
  default     = "my-test-bucket"
}

variable "lambda_code_path" {
  description = "Chemin vers le zip de code Lambda"
  type        = string
  default     = "code.zip"
}
