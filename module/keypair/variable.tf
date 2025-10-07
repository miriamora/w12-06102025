variable "aws_region" {
  description = "which aws region do you want to deploy in?"
}

variable "key_name" {
  description = "Enter the desired key name"
}

variable "RSA_bits" {
  description = "RSA bits desired - usually 2048 or 4096 for extreme security"
  default = 4096
}