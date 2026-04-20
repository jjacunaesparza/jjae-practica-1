module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.19.0"

  name = "vpc-${var.subject}"
#  cidr = "10.0.0.0/16"
  cidr = var.vpc_cidr

  azs             = ["${var.azs[0]}", "${var.azs[1]}"]
  public_subnets  = ["${var.public_subnets[0]}", "${var.public_subnets[1]}"]
  private_subnets = ["${var.private_subnets[0]}", "${var.private_subnets[1]}"]

  # Nombres para las subnets (opcional, pero útil para identificar recursos)
  public_subnet_names  = ["${var.subject}-subnet-public-a", "${var.subject}-subnet-public-b"]
  private_subnet_names = ["${var.subject}-subnet-private-a", "${var.subject}-subnet-private-b"]

  igw_tags = {
    Name = "vpc-${var.subject}-igw"
  }

  public_route_table_tags = {
    Name = "vpc-${var.subject}-rt-public"
  }

  private_route_table_tags = {
    Name = "vpc-${var.subject}-rt-private"
  }

  enable_nat_gateway   = true
  single_nat_gateway   = true
  enable_dns_support   = true
  enable_dns_hostnames = true
}