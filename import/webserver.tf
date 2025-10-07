
resource "aws_instance" "webserver" {
  ami                                  = "ami-08982f1c5bf93d976"
  associate_public_ip_address          = true
  availability_zone                    = "us-east-1c"
  instance_type                        = "t3.micro"
  key_name                             = "rds-key"
  security_groups                      = ["launch-wizard-1"]
  tags = {
    Name = "webserver-imported"
  }
  vpc_security_group_ids      = ["sg-090babe8337f3b37c"]
}
