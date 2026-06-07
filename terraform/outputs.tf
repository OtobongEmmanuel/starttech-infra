output "frontend_bucket" {
  value = module.storage.s3_bucket_name
}

output "cloudfront_url" {
  value = module.storage.cloudfront_domain_name
}

output "redis_endpoint" {
  value = module.storage.redis_endpoint
}

output "alb_dns_name" {
  value = module.compute.alb_dns_name
}

output "cloudwatch_log_group" {
  value = module.monitoring.log_group_name
}

output "cloudwatch_dashboard" {
  value = module.monitoring.dashboard_name
}

output "ecr_repository_url" {
  value = aws_ecr_repository.backend.repository_url
}
