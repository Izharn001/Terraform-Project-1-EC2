provider "aws" {
  region = var.aws_region
}

resource "aws_security_group" "ssh_access" {
  name        = "terraform-ssh-access"
  description = "Allow SSH access"

  ingress {
    description = "SSH form my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "myEC2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.ssh_access.id]

  tags = {
    name = var.instance_name
  }

}
