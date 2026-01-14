data "terraform_remote_state" "network" {
  backend = "s3"
  config = {
    bucket = "shams-remote-state-bucket"
    key    = "network/terraform.tfstate"
    region = "us-east-1"
  }
}