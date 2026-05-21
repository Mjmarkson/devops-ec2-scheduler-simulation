resource "aws_instance" "dev_server" {
  ami           = "ami-12345678"
  instance_type = "t2.micro"

  tags = {
    Name = "dev-nginx"
    "start time" = "08:00"
    "stop time" = "20:00"
  }


}