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
  bucket_name = "dev_name_of_bucket_unique"
  region_name = "us-east-1"
}

module "key_pair" {
  source = "../../keypair"
  key_name = "dev_test"
  aws_region = "us-east-1"

}

module "lightsail" {
  source = "../../lightsail_with_key"
  lightsail_keypair_name = "lightsaber"
  lightsail_server_name = "dev_lightsail_server"
}