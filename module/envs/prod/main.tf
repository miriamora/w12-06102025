terraform {
  required_providers {
    aws={
        source = "hashicorp/aws"
        version = "4.61.0"
    }
  }
}

module "s3_module_call" {
  source = "../../s3"
  bucket_name = "prod_name_of_bucket_unique"
  region_name = "us-east-1"
}