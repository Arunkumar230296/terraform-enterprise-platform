resource "aws_cloudwatch_log_group" "app" {

  name = "/${var.environment}/application"

  retention_in_days = 7

}
