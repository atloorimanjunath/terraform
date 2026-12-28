variable "ami_id" {
  type = string
  default = "ami-0055977a6e828a4f4"
  description = "instance ami id"
}

variable "instance-type" {
    type = string
    default = "t3.micro"
}

variable "ec2-instance" {
  type = map
  default = {
    Name = "roboshop-mongodb"
    terraform = true
    Environment = "dev"
    project = "roboshop"
    component = "mongodb"
  }
}

variable "cidr" {
  type = list 
  default = ["0.0.0.0/0"]
}

variable "port" {
  type = number
  default = 0
}