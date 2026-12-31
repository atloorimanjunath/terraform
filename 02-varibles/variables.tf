variable "ami_id" {
  type = string
  #default = "ami-0055977a6e828a4f4"
  description = "instance ami id"
}

variable "instance_type" {
    type = string
    #default = "t3.micro"

    validation {
    condition     = contains(["t3.micro","t3.small","t3.large","t3.medium"], var.instance_type)
    error_message = "Instance_type must be t3.micro and t3.small and t3.large or t3.medium"
  }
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

variable "from_port" {
  type = number
  default = 0
}