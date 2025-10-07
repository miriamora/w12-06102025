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
    alias = "useast1"
}

provider "aws" {
    region = "us-east-2"
    profile = "default"
    alias = "useast2"
}

resource "aws_vpc" "vpc1" {
  cidr_block = "10.0.0.0/16"
  provider = aws.useast1
}

resource "aws_vpc" "vpc2" {
  cidr_block = "192.168.0.0/16"
  provider = aws.useast2
}