resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  region =  "us-east-1"
  tags = {
    Name = "shams-main-vpc"
  }
}

resource "aws_subnet" "main" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1a"
  tags = {
    Name = "shams-main-subnet"
  }
}