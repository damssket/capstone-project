output "alb_dns_name" {
  description = "ALB public DNS name - use this to test your app"
  value       = aws_lb.main.dns_name
}

output "page1_url" {
  description = "Direct URL to Page 1"
  value       = "http://${aws_lb.main.dns_name}/page1"
}

output "page2_url" {
  description = "Direct URL to Page 2"
  value       = "http://${aws_lb.main.dns_name}/page2"
}

output "ecr_repository_url" {
  description = "ECR repository URL"
  value       = data.aws_ecr_repository.app.repository_url
}

output "ecs_cluster_name" {
  description = "ECS cluster name"
  value       = aws_ecs_cluster.main.name
}

output "ecs_service_name" {
  description = "ECS service name"
  value       = aws_ecs_service.app.name
}
