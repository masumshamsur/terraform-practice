provider "aws" {
  region = "us-east-1"
}

module "web_server" {
  source        = "./modules/ec2-instance"
  ami           = "ami-07ff62358b87c7116"
  instance_type = "t3.micro"
  name          = "shams-WebServer"
}

output "server_ip" {
  value = module.web_server.public_ip
}
