provider "aws" {
    profile = "default"
    region = "us-east-1"
    }

resource "aws_instance" "web-server" {
    ami           = "ami-068c0051b15cdb816"
    instance_type = var.instance_type     

    tags = {
        Name = var.instance_name
    }
}