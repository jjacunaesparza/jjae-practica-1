output "instance_hostname" {
  description = "Private DNS name of the EC2 instance."
  value       = aws_instance.my_first_server.private_dns
}

output "public_ip" {
  value = aws_instance.my_first_server.public_ip
}

output "vpc_id" {
  value = module.vpc.vpc_id
  description = "ID de la VPC vpc-jjae"
}

output "subnet_public_1" {
  value = module.vpc.public_subnets[0]
  description = "Subnet Pública 1"
}

output "subnet_public_2" {
  value = module.vpc.public_subnets[1]
  description = "Subnet Pública 2"
}

output "subnet_private_1" {
  value = module.vpc.private_subnets[0]
  description = "Subnet Privada 1"
}

output "subnet_private_2" {
  value = module.vpc.private_subnets[1]
  description = "Subnet Privada 2"
}

output "ecr_url" {
  value = module.ecr.repository_url
  description = "URI de repositorio de Docker jjae-webapp"
}