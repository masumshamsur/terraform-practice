# create a s3 bucket to store remote state- 'shams-remote-state-bucket'

resource "aws_instance" "web" {
  ami           = "ami-07ff62358b87c7116" # Replace with a valid AMI in your region
  instance_type = "t3.micro"
  region = "us-east-1"
  subnet_id     = data.terraform_remote_state.network.outputs.subnet_id

  tags = {
    Name = "remote-state-data-sourcecompute"
  }
}