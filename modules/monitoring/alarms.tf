resource "aws_cloudwatch_metric_alarm" "ec2_cpu" {

  alarm_name = "${var.environment}-ec2-cpu-high"

  metric_name = "CPUUtilization"

  namespace = "AWS/EC2"

  statistic = "Average"

  period = 300

  evaluation_periods = 2

  threshold = 80

  comparison_operator = "GreaterThanThreshold"


  dimensions = {
    InstanceId = var.ec2_instance_id
  }


  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]

}



resource "aws_cloudwatch_metric_alarm" "rds_cpu" {

  alarm_name = "${var.environment}-rds-cpu-high"

  metric_name = "CPUUtilization"

  namespace = "AWS/RDS"

  statistic = "Average"

  period = 300

  evaluation_periods = 2

  threshold = 80

  comparison_operator = "GreaterThanThreshold"


  dimensions = {
    DBInstanceIdentifier = var.rds_instance_id
  }


  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]

}
