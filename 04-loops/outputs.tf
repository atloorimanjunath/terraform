output "instance_public_ip" {
  description = "The public IP address of the web server."
  value       = aws_instance.roboshop[0].private_ip
}
