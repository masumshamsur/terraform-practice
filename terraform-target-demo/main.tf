provider "aws" {
  region = var.aws_region
}

resource "aws_instance" "example" {
  ami           = var.ami_id
  instance_type = "t3.micro"
  tags = {
    Name = "ExampleEC2"
  }
}

resource "aws_s3_bucket" "example" {
  bucket = var.bucket_name
  force_destroy = true
}