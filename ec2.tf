data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "my_first_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  key_name = "learn-terraform-key"

  vpc_security_group_ids      = [module.ec2_sg.security_group_id]
  subnet_id                   = module.vpc.public_subnets[0]
  associate_public_ip_address = true

  user_data = "${file("apache-install.sh")}"

  tags = {
    Name        = var.instance_name
    Descripcion = "Instancia EC2 para aprendizaje"
  }
}

# Defino un Security Group para la instancia EC2, que permite el tráfico entrante a los puertos 22 (SSH), 80 (HTTP) y 443 (HTTPS), y permite todo el tráfico saliente.
# El objetivo del server fisico EC2 es probar el script de Apache Server.
module "ec2_sg" {
  source = "terraform-aws-modules/security-group/aws"
  name   = "ec2-sg-${var.subject}"
  vpc_id = module.vpc.vpc_id

  ingress_with_cidr_blocks = [
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      description = "SSH"
      cidr_blocks = "0.0.0.0/0"
    },
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      description = "HTTP"
      cidr_blocks = "0.0.0.0/0"
    },
    {
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      description = "HTTPS"
      cidr_blocks = "0.0.0.0/0"
    }
  ]

  egress_rules = ["all-all"]
}
