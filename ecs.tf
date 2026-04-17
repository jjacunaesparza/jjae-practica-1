resource "aws_ecs_cluster" "cluster" {
  name = "jjae-ecs-cluster"
}

# Esto es para crear un grupo de logs en CloudWatch, que luego usaremos para almacenar los logs de nuestra aplicación.
resource "aws_cloudwatch_log_group" "logs_jjae_webapp" {
  name              = "/ecs/jjae-ecs-cluster"
  retention_in_days = 3
}
