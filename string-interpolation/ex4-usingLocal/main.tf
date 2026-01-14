variable "app" {
    default = "shams-app"
}
variable "env" {
    default = "dev"
}

locals {
  name_prefix = "${var.app}-${var.env}"
}

resource "aws_instance" "web" {
  ami           = "ami-068c0051b15cdb816"
  instance_type = "t3.micro"

  tags = {
    Name = "${local.name_prefix}-web"
  }
}
