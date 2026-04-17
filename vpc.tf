module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.19.0"

  name = "vpc-jjae"
  cidr = "10.0.0.0/16"

  azs             = ["us-east-1a", "us-east-1b"]
  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets = ["10.0.3.0/24", "10.0.4.0/24"]

  # Nombres para las subnets (opcional, pero útil para identificar recursos)
  public_subnet_names  = ["jjae-subnet-public-a", "jjae-subnet-public-b"]
  private_subnet_names = ["jjae-subnet-private-a", "jjae-subnet-private-b"]

  igw_tags = {
    Name = "vpc-jjae-igw"
  }

  public_route_table_tags = {
    Name = "vpc-jjae-rt-public"
  }

  private_route_table_tags = {
    Name = "vpc-jjae-rt-private"
  }

  enable_nat_gateway   = true
  single_nat_gateway   = true
  enable_dns_hostnames = true
}