resource "aws_instance" "state-file" {
  ami = var.ami_id
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.state-file.id]

  tags = var.ec2-instance
}

resource "aws_security_group" "state-file" {
  name        = "roboshop-dev-state"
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
    Name = "roboshop-dev-state"
  }

  lifecycle {
    create_before_destroy = true
  }
}