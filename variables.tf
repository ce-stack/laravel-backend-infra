variable "project_name" {
  type        = string
  description = "Project name"
}

variable "environment" {
  type        = string
  description = "Environment name"
}

variable "aws_region" {
  type        = string
  description = "AWS region"
}

variable "allowed_bucket_actions" {
  type        = list(string)
  description = "Allowed S3 actions for the Laravel service"
}

variable "db_name" {
  type        = string
  description = "Database name"
}

variable "db_username" {
  type        = string
  description = "Database username"
}

variable "db_password" {
  type        = string
  description = "Database password"
  sensitive   = true
}

variable "db_instance_class" {
  type        = string
  description = "RDS instance class"
}

variable "db_allocated_storage" {
  type        = number
  description = "RDS allocated storage in GB"
}

variable "mysql_engine_version" {
  type        = string
  description = "MySQL engine version"
}

variable "cloudwatch_retention_days" {
  type        = number
  description = "CloudWatch logs retention days"
}

variable "redis_node_type" {
  type        = string
  description = "Redis node type"
}

variable "redis_engine_version" {
  type        = string
  description = "Redis engine version"
}

