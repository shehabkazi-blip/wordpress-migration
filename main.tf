provider "aws" {
  region = "us-west-2" # Set region
}

# Fetch latest Ubuntu 24.04 AMI ID automatically from AWS SSM Parameter Store
data "aws_ssm_parameter" "ubuntu" {
  name = "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id"
}

resource "aws_instance" "wordpress_test_server" {
  ami           = data.aws_ssm_parameter.ubuntu.value # Uses the fetched SSM parameter value
  instance_type = "t3.small"

  tags = {
    Name = "WordPress-Docker-Test"
  }

  vpc_security_group_ids = [aws_security_group.allow_web.id]
}

resource "aws_security_group" "allow_web" {
  name_prefix = "allow_web_traffic-" # Unique prefix to avoid duplicate name conflicts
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