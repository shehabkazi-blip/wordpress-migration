provider "aws" {
  region = "us-west-2" # Set region
}

# 100% Reliable AMI Data Source for us-west-2 (Ubuntu 24.04 LTS)
data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical Official Owner ID
}

resource "aws_instance" "wordpress_test_server" {
  ami           = data.aws_ami.ubuntu.id # Dynamically fetches the exact valid AMI ID
  instance_type = "t3.small"

  tags = {
    Name = "WordPress-Docker-Test"
  }

  vpc_security_group_ids = [aws_security_group.allow_web.id]
}

resource "aws_security_group" "allow_web" {
  name_prefix = "allow_web_traffic-"
  description = "Allow web traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

output "instance_public_ip" {
  value = aws_instance.wordpress_test_server.public_ip
}