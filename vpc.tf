module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.19.0"

  name = "vpc-${var.subject}"
#  cidr = "10.0.0.0/16"
  cidr = var.vpc_cidr

  azs             = ["us-east-1a", "us-east-1b"]
  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets = ["10.0.3.0/24", "10.0.4.0/24"]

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