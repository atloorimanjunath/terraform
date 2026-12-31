variable "ingress_rules" {
  default = {
    ssh = {
        port = 22
        protocol = "Tcp"
        cidr_blocks  = ["0.0.0.0/0"]
        description = "allow all port no 22"
    },
    frontend = {
        port = 8080
        protocol = "Tcp"
        cidr_blocks  = ["0.0.0.0/0"]
        description = "opening port no 80"
    }
  }
}