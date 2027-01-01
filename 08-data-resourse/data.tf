# Fetch the latest RHEL 9 AMI
data "aws_ami" "devops" {
  most_recent = true
  owners      = ["973714476881"] # Red Hat official account ID

#   filter {
#     name   = "Virtualization-type"
#     values = ["hvm"]
#   }

  
  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }


}


output "ami_id" {
  value = data.aws_ami.devops.id
}