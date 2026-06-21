output "uploads_bucket_name" {
  value = aws_s3_bucket.uploads.bucket
}

output "jobs_queue_url" {
  value = module.jobs_queue.queue_url
}

output "jobs_queue_arn" {
  value = module.jobs_queue.queue_arn
}

output "cloudwatch_log_group_name" {
  value = aws_cloudwatch_log_group.app.name
}

output "laravel_app_role_arn" {
  value = aws_iam_role.laravel_app.arn
}

output "db_endpoint" {
  value = aws_db_instance.mysql.address
}

output "db_port" {
  value = aws_db_instance.mysql.port
}

output "redis_endpoint" {
  value = try(aws_elasticache_cluster.redis.cache_nodes[0].address, null)
}

output "redis_port" {
  value = aws_elasticache_cluster.redis.port
}