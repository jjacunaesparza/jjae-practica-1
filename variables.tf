variable "instance_name" {
  description = "Value of the EC2 instance's Name tag."
  type        = string
  default     = "learn-terraform"
}

variable "instance_type" {
  description = "The EC2 instance's type."
  type        = string
  default     = "t3.micro"
}

# variable "ecr_access_arns" {
#   description = "List of ARNs that have read/write access to the ECR repository."
#   type        = list(string)
#   default     = ["arn:aws:iam::557643338880:user/juan"]
# }

variable "image_tag" {
  description = "Tag for the Docker image to be pushed to ECR."
  type    = string
  default = "latest"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "enable-dns" {
  description = "Enable DNS support for the VPC."
  type    = bool
  default = true
}

variable "subject" {
  description = "Subject for the Docker image to be pushed to ECR."
  type    = string
  default = "jjae"
}

variable "port" {
  description = "Port for the Docker container."
  type    = number
  default = 3000
}

variable "region" {
  description = "AWS region to deploy resources in."
  type        = string
  default     = "us-east-1"
}

variable "azs" {
  description = "List of Availability Zones for the VPC subnets."
  type        = list(string)

  default = ["us-east-1a", "us-east-1b"]
}

variable "public_subnets" {
  description = "List of CIDR blocks for the public subnets."
  type = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnets" {
  description = "List of CIDR blocks for the private subnets."
  type = list(string)
  default = ["10.0.3.0/24", "10.0.4.0/24"]
}