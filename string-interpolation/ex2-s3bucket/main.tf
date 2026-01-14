provider "aws" {
    region = "us-east-1"
}

variable "app" {
    default = "shams-app"
}
variable "env" {
    default = "dev"
}

resource "aws_s3_bucket" "app_bucket" {
    bucket = "${var.app}-${var.env}-bucket"
}

output "bucket_name" {
    value = aws_s3_bucket.app_bucket.bucket
}

output "bucket_arn" {
    value = aws_s3_bucket.app_bucket.arn
}