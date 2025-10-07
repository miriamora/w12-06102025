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

import {
  to = aws_instance.webserver
  id = "i-0c718d1028d6ae0fc"
}


