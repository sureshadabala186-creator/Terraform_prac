terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1" # Mumbai region (change if preferred)
}

# Automatically fetches the latest Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

resource "aws_instance" "jenkins_ec2" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t3.micro" # Free-tier eligible in ap-south-1

  tags = {
    Name = "Jenkins-Terraform-EC2"
  }
}

output "ec2_public_ip" {
  value = aws_instance.jenkins_ec2.public_ip
}
