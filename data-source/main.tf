terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.14.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
  profile = "default"
}

data "aws_instance" "aws-instance" {
  instance_id = "i-0c718d1028d6ae0fc"
}

resource "aws_instance" "server1" {
  ami = data.aws_instance.aws-instance.ami
  instance_type = data.aws_instance.aws-instance.instance_type
  key_name = data.aws_instance.aws-instance.key_name
  availability_zone = data.aws_instance.aws-instance.availability_zone
}

data "aws_ami" "example" {
  most_recent      = true
  owners           = ["amazon"]

  filter {
    name   = "name"
    values = ["myami-*"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}