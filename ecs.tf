resource "aws_ecs_cluster" "cluster" {
  name = "jjae-ecs-cluster"
}

# Esto es para crear un grupo de logs en CloudWatch, que luego usaremos para almacenar los logs de nuestra aplicación.
resource "aws_cloudwatch_log_group" "logs_jjae_webapp" {
  name              = "/ecs/jjae-ecs-cluster"
  retention_in_days = 3
}

# Task definition para Fargate, que define cómo se ejecutará nuestra aplicación en ECS. Aquí especificamos la imagen del contenedor, los recursos asignados, y la configuración de logs.
resource "aws_ecs_task_definition" "task" {
  family = "jjae-rickandmorty"
  network_mode = "awsvpc"
  requires_compatibilities = [ "FARGATE" ]
  cpu = "256" # Asigno un cuarto de core, 0.25 vCPU; 1 vCPU = 1024 CPU units
  memory = "512" # Asigno 512 MB de RAM, el mínimo para Fargate es 512 MB
  container_definitions = jsonencode([{
    name = "rickandmorty-webapp",
    image = "${module.ecr.repository_url}:${var.image_tag}",
    portMappings = [
      {
        containerPort = 3000,
        hostPort = 3000
      }
    ],
    logConfiguration = {
      logDriver = "awslogs",
      options = {
        awslogs-group = "/ecs/jjae-ecs-cluster"
        awslogs-region = "us-east-1"
        awslogs-stream-prefix = "ecs"
      }
    }
  }])

  execution_role_arn = aws_iam_role.ecs_execution_role.arn
}