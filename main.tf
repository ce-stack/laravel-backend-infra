locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

resource "aws_s3_bucket" "uploads" {
  bucket = "${local.name_prefix}-uploads"
}

resource "aws_cloudwatch_log_group" "app" {
  name              = "/aws/laravel/${local.name_prefix}"
  retention_in_days = var.cloudwatch_retention_days
}

module "jobs_queue" {
  source = "./modules/sqs"

  queue_name                 = "${local.name_prefix}-jobs"
  visibility_timeout_seconds = 60
}

resource "aws_iam_role" "laravel_app" {
  name = "${local.name_prefix}-app-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_policy" "laravel_app_policy" {
  name = "${local.name_prefix}-app-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = var.allowed_bucket_actions
        Resource = [
          aws_s3_bucket.uploads.arn,
          "${aws_s3_bucket.uploads.arn}/*"
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "sqs:SendMessage",
          "sqs:ReceiveMessage",
          "sqs:DeleteMessage",
          "sqs:GetQueueAttributes"
        ]
        Resource = module.jobs_queue.queue_arn
      },
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
        Resource = "${aws_cloudwatch_log_group.app.arn}:*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "laravel_app" {
  role       = aws_iam_role.laravel_app.name
  policy_arn = aws_iam_policy.laravel_app_policy.arn
}

resource "aws_db_instance" "mysql" {
  identifier        = "${local.name_prefix}-mysql"
  db_name           = var.db_name
  engine            = "mysql"
  engine_version    = var.mysql_engine_version
  instance_class    = var.db_instance_class
  allocated_storage = var.db_allocated_storage

  username = var.db_username
  password = var.db_password

  skip_final_snapshot = true
  publicly_accessible = false

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_elasticache_cluster" "redis" {
  cluster_id           = "${local.name_prefix}-redis"
  engine               = "redis"
  engine_version       = var.redis_engine_version
  node_type            = var.redis_node_type
  num_cache_nodes      = 1
  parameter_group_name = "default.redis7"
  port                 = 6379

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}