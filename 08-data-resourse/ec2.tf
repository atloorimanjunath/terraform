resource "aws_instance" "aws" {
  ami = data.aws_ami.devops.id
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.aws.id]

  tags = {
    Name = "aws-instance"
 }
}

resource "aws_security_group" "aws" {
  name        = "web"
  description = "Allow TLS inbound traffic and all outbound traffic"
  
  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = {
    Name = "roboshop-web"
  }
}