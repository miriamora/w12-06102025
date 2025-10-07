terraform {
  required_providers {
    aws={
        source = "hashicorp/aws"
        version = "4.61.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "tls_private_key" "tls" {
  rsa_bits = var.RSA_bits
  algorithm = "RSA"
}

resource "aws_key_pair" "key_pair" {
  key_name = var.key_name
  public_key = tls_private_key.tls.public_key_openssh
}

resource "local_file" "private_key" {
  filename = "${aws_key_pair.key_pair.key_name}.pem" 
  file_permission = "0400"
  content = tls_private_key.tls.private_key_pem
}