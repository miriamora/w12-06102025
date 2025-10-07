terraform {
  required_providers {
    aws={
        version = "4.61.0"
        source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_ebs_volume" "exampdev_volumele" {
  availability_zone = "us-east-1"
  size              = 40

  tags = {
    Name = "dev_volume"
  }
}
