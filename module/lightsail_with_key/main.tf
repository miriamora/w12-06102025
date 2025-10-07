terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "4.61.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_lightsail_instance" "dev_lightsail" {
  name = var.lightsail_server_name
  blueprint_id = var.blueprint_id
  bundle_id = var.bundle_id
  key_pair_name = aws_lightsail_key_pair.lightsail_key.name
  availability_zone = var.availability_zone
}

resource "tls_private_key" "lightsail" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_lightsail_key_pair" "lightsail_key" {
  name       = var.lightsail_keypair_name
  public_key = tls_private_key.lightsail.public_key_openssh
}

resource "local_file" "private_key" {
  content  = tls_private_key.lightsail.private_key_pem
  filename = "${aws_lightsail_key_pair.lightsail_key.name}.pem"
  file_permission = "0400"
}
