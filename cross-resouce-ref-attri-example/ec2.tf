resource "aws_instance" "web_server" {
  ami           = "ami-068c0051b15cdb816"  # Amazon Linux 2 (us-east-1)
  instance_type = "t2.micro"

  subnet_id = aws_subnet.public.id   # 🔗 reference

  vpc_security_group_ids = [
    aws_security_group.web_sg.id     # 🔗 reference
  ]

  tags = {
    Name = "web-server"
  }
}
