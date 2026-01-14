terraform {
    backend "s3" {
        bucket = "shams-remote-state-bucket"
        key    = "network/terraform.tfstate"
        region = "us-east-1"
    }
}