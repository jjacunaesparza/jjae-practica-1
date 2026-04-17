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
  type    = string
  default = "latest"
}