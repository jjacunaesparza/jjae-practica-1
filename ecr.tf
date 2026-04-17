module "ecr" {
  source = "terraform-aws-modules/ecr/aws"

  repository_name = "jjae-webapp"

  depends_on = [aws_iam_role.ecr_role]
  repository_read_write_access_arns = [aws_iam_role.ecr_role.arn]

  repository_lifecycle_policy = jsonencode({
    rules = [
      {
        rulePriority = 1,
        description  = "Keep last 30 images",
        selection = {
          tagStatus     = "tagged",
          tagPrefixList = ["v"],
          countType     = "imageCountMoreThan",
          countNumber   = 30
        },
        action = {
          type = "expire"
        }
      }
    ]
  })

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}