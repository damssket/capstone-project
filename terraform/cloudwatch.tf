resource "aws_cloudwatch_log_group" "ecs_app" {
  name              = "/ecs/capstone-app"
  retention_in_days = 7

  tags = {
    Name = "capstone-logs"
  }
}
