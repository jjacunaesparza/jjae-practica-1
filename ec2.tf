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

  vpc_security_group_ids      = [module.web_server_sg.security_group_id]
  subnet_id                   = module.vpc.public_subnets[0]
  associate_public_ip_address = true

  user_data = "${file("apache-install.sh")}"

  tags = {
    Name        = var.instance_name
    Descripcion = "Instancia EC2 para aprendizaje"
  }
}
