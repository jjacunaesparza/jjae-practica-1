output "instance_hostname" {
  description = "Private DNS name of the EC2 instance."
  value       = aws_instance.my_first_server.private_dns
}

output "public_ip" {
  value = aws_instance.my_first_server.public_ip
}