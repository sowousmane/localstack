# SNS topic
resource "aws_sns_topic" "topic" {
  name = "my-topic"
}

# SQS queue
resource "aws_sqs_queue" "queue" {
  name = "my-queue"
}

# Subscription SQS -> SNS
resource "aws_sns_topic_subscription" "sub" {
  topic_arn = aws_sns_topic.topic.arn
  protocol  = "sqs"
  endpoint  = aws_sqs_queue.queue.arn
}
