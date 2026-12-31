resource "aws_instance" "mongodb" {
  ami = var.ami_id
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.mongodb.id]

  tags = merge(var.ec2-instance,
  {Name = "mongodb-roboshop"})
}

resource "aws_security_group" "mongodb" {
  name        = "web"
  description = "Allow TLS inbound traffic and all outbound traffic"
  
  ingress {
    from_port        = var.from_port
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = var.cidr
  }

  egress {
    from_port        = var.from_port
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = var.cidr
  }

  tags = {
    Name = "mongodb"
  }
}