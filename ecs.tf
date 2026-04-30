locals { # Ejemplo de definicion de variables locales para el tipo de lanzamiento y la asignación de IP pública, que luego usaré en la definición del servicio ECS.
  launch-type = "FARGATE"
  public-ip   = true
}

resource "aws_ecs_cluster" "cluster" {
  name = "${var.subject}-ecs-cluster"
}

# Esto es para crear un grupo de logs en CloudWatch, que luego usaremos para almacenar los logs de nuestra aplicación.
resource "aws_cloudwatch_log_group" "logs_jjae_webapp" {
  name              = "/ecs/${var.subject}-ecs-cluster"
  retention_in_days = 3
}

# Task definition para Fargate, que define cómo se ejecutará nuestra aplicación en ECS. Aquí especificamos la imagen del contenedor, los recursos asignados, y la configuración de logs.
resource "aws_ecs_task_definition" "task" {
  family                   = "${var.subject}-rickandmorty"
  network_mode             = "awsvpc"
  requires_compatibilities = [local.launch-type]
  cpu                      = "256" # Asigno un cuarto de core, 0.25 vCPU; 1 vCPU = 1024 CPU units
  memory                   = "512" # Asigno 512 MB de RAM, el mínimo para Fargate es 512 MB

  container_definitions = jsonencode([{
    name  = "rickandmorty-webapp",
    image = "${module.ecr.repository_url}:latest",
    portMappings = [
      {
        containerPort = "${var.port}",
        hostPort      = "${var.port}"
      }
    ],

    logConfiguration = {
      logDriver = "awslogs",
      options = {
        awslogs-group         = "/ecs/${var.subject}-ecs-cluster"
        awslogs-region        = "${var.region}"
        awslogs-stream-prefix = "ecs"
      }
    }
  }])

  execution_role_arn = aws_iam_role.ecs_execution_role.arn
}

# Security group para el servicio ECS, que permite el tráfico entrante al puerto 3000 (donde corre nuestra aplicación) y permite todo el tráfico saliente.
module "web_server_sg" {
  source = "terraform-aws-modules/security-group/aws"

  name   = "ecs-sg-${var.subject}"
  vpc_id = module.vpc.vpc_id

  ingress_with_cidr_blocks = [
    {
      from_port   = var.port
      to_port     = var.port
      protocol    = "tcp"
      description = "Allow inbound traffic to web app"
      cidr_blocks = "0.0.0.0/0"
    }
  ]

  egress_with_cidr_blocks = [
    {
      from_port   = 0
      to_port     = 0
      protocol    = -1
      description = "Allow all outbound"
      cidr_blocks = "0.0.0.0/0"
    }
  ]
}

# Servicio ECS que ejecuta la tarea definida anteriormente. Aquí especificamos el cluster donde se ejecutará, la definición de la tarea, el tipo de lanzamiento (Fargate), y la configuración de red (subnets y security groups).
resource "aws_ecs_service" "service" {
  name            = "${var.subject}-rickandmorty"
  cluster         = aws_ecs_cluster.cluster.id
  task_definition = aws_ecs_task_definition.task.arn
  launch_type     = local.launch-type

  network_configuration {
    subnets          = module.vpc.public_subnets # No se usan [ ] porque el modulo VPC ya pone en sus outputs una lista de subnets publicas
    security_groups  = [module.web_server_sg.security_group_id]
    assign_public_ip = local.public-ip
  }

  desired_count = 1  # Cantidad de contenedores que queremos ejecutar. En este caso, solo uno para probar la aplicación.
  force_new_deployment = true # Esto fuerza a que cada vez que apliquemos cambios, se despliegue una nueva versión de la tarea, lo cual es útil para ver los cambios reflejados inmediatamente.
}
