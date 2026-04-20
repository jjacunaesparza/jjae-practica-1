terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.40.0"
    }
  }

#  required_version = ">= 1.2"
}


provider "aws" {
  region = var.region

  default_tags {
    tags = {
        "Terraform" = "True"
    }
  }
}