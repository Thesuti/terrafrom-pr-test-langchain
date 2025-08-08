provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "my_dummy_bucket" {
  bucket = "my-awesome-dummy-bucket-12345"
  acl    = "private"

  tags = {
    Name        = "MyDummyBucket"
    Environment = "Development"
  }
}

resource "aws_iam_user" "my_dummy_user" {
  name = "dummy-developer-user"
  path = "/developers/"

  tags = {
    Department = "Engineering"
    Project    = "DummyProject"
  }
}

resource "aws_iam_access_key" "my_dummy_access_key" {
  user = aws_iam_user.my_dummy_user.name
}

resource "aws_sns_topic" "my_dummy_sns_topic" {
  name = "my-dummy-notifications"

  tags = {
    Purpose = "Notifications"
  }
}

output "s3_bucket_id" {
  description = "The ID of the dummy S3 bucket."
  value       = aws_s3_bucket.my_dummy_bucket.id
}

output "iam_user_name" {
  description = "The name of the dummy IAM user."
  value       = aws_iam_user.my_dummy_user.name
}

output "sns_topic_arn" {
  description = "The ARN of the dummy SNS topic."
  value       = aws_sns_topic.my_dummy_sns_topic.arn
}
