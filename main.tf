provider "aws" {
  region = "us-west-2"
}

resource "aws_instance" "wordpress_test_server" {
  ami           = "ami-0efcece6bede3fd76"
  instance_type = "t3.small"

  tags = {
    Name = "WordPress-Docker-Test"
  }
}