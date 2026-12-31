variable "project" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}

variable "instance" {
  type = map
  default = {
    mongodb = {
        instance_type = "t3.micro",
        port = 27017,
        protocol = "Tcp"
    },
    redis = {
        instance_type = "t3.micro",
        port = 6379,
        protocol = "Tcp"
    },
     mysql = {
        instance_type = "t3.micro",
        port = 3306,
        protocol = "Tcp"
    },
     rabbitmq = {
        instance_type = "t3.micro",
        port = 5672,
        protocol = "Tcp"
    },
     catalogue = {
        instance_type = "t3.micro",
        port = 8080,
        protocol = "Tcp"
    },
     user = {
        instance_type = "t3.micro",
        port = 8080,
        protocol = "Tcp"
    },
     cart = {
        instance_type = "t3.micro",
        port = 8080,
        protocol = "Tcp"
    },
     shipping = {
        instance_type = "t3.micro",
        port = 8080,
        protocol = "Tcp"
    },
     payment = {
        instance_type = "t3.micro",
        port = 8080,
        protocol = "Tcp"
    },
    frontend = {
      instance_type = "t3.micro",
      port = 80,
      protocol = "Tcp"
    }
  }
}

variable "domain_name" {
  default = "manjudev.store"
}

variable "zone_id" {
  default = "Z08059403V39DFHFYYXG0"
}