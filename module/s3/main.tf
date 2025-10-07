terraform {
  required_providers {
    aws={
        version = "4.61.0"
        source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = var.region_name
}

resource "aws_s3_bucket" "dev-bucket" {
  bucket = var.bucket_name
}