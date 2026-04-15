provider "aws" {
  region = "us-east-1"
}

# data "aws_ami" "ubuntu" {

#   most_recent = true

#   filter {
#     name = "name"
#     values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
#   }

#   owners = ["099720109477"] # Canonical
# }

resource "aws_instance" "my_first_server" {
  ami           = "ami-0ec10929233384c7f"
  instance_type = "t3.micro"

  tags = {
    Name = "learn-terraform"
  }
}
