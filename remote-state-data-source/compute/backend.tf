terraform {
  backend "s3" {
    bucket = "shams-remote-state-bucket"
    key    = "compute/terraform.tfstate"
    region = "us-east-1"
  }
}