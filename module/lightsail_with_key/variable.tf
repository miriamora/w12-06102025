variable "lightsail_server_name" {
  type = string
  description = "lightsail server name"
}

variable "availability_zone" {
  description = "enter the availability zone to deploy in"
  default = "us-east-1a"
}

variable "bundle_id" {
  description = "enter lightsail instance type eg nano_2_0 is default"
  default = "nano_2_0"
}

variable "blueprint_id" {
  description = "what linux flavor? default is Amazon_Linux_2"
  default = "amazon_linux_2"
}

variable "lightsail_keypair_name" {
  
}