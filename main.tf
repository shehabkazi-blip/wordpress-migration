provider "aws" {
  region = "us-east-1" # Apnar prefered region ekhane change korte paren
}

resource "aws_instance" "wordpress_test_server" {
  ami           = "ami-0453ec754f44f9a4a" # Ubuntu 24.04 LTS (us-east-1 region er jonno)
  instance_type = "t3.small"

  tags = {
    Name = "WordPress-Docker-Test"
  }

  # Security Group (Port 22, 80, 8080 open rakhar jonno)
  vpc_security_group_ids = [aws_security_group.allow_web.id]
}

resource "aws_security_group" "allow_web" {
  name        = "allow_web_traffic"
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

  ingress {
    from_port   = 8080
    to_port     = 8080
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
