resource "aws_instance" "roboshop" {
  for_each = var.instance
  ami           = "ami-0055977a6e828a4f4" 
  instance_type = "t3.micro"
  vpc_security_group_ids = [
    aws_security_group.roboshop[each.key].id,
    aws_security_group.common.id
  ]

  tags = {
    Name = "${var.project}-${var.environment}-${each.key}"
  }
}

resource "aws_security_group" "roboshop"{
    for_each = var.instance
    name = "${var.project}-${var.environment}-${each.key}"
    description = "A component security group for instances"


    ingress {
    from_port        = each.value.port
    to_port          = each.value.port
    protocol         = each.value.protocol
    cidr_blocks      = ["0.0.0.0/0"]
  }

   egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

   tags = {
        Name = "${var.project}-${var.environment}-${each.key}"
    }
}


resource "aws_security_group" "common"{
    name = "${var.project}-${var.environment}-all"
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
        Name = "${var.project}-${var.environment}-all"
    }
}