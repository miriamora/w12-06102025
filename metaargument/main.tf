terraform {
  required_providers {
    aws={
        source = "hashicorp/aws"
        version = "4.61.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

/*
resource "aws_instance" "dev-webserver" {
  count = 2
  ami = "ami-0c2b8ca1dad447f8a"
  instance_type = "t2.micro"
  tags = {
    name = "dev-webserver"
    team = "dev_team_${count.index}"
  }
}
*/

variable "instance_types" {
  type = set(string)
  default = ["t2.micro" , "t2.small"]
}

resource "aws_instance" "name" {
    for_each = var.instance_types
    ami = "ami-0c2b8ca1dad447f8a"
    instance_type = each.key
  }