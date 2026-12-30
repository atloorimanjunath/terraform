variable "environment" {
  default = "dev"
}

variable "instance" {
  type = list
  default = ["mongodb","redis","mysql","rabbitmq","catalogue","cart","user","shipping","payment","frontend"]
}

variable "project" {
  default = "roboshop"
}

variable "hosted_id" {
  default = "Z08059403V39DFHFYYXG0"
}

variable "domain_name" {
  default = "manjudev.store"
}