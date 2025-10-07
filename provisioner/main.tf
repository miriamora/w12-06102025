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

resource "aws_instance" "dev-webserver-152688" {
  ami = "ami-0c2b8ca1dad447f8a"
  instance_type = "t4.xlarge"

}