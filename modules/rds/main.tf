resource "aws_db_instance" "this" {


  identifier = var.db_name


  engine = "mysql"


  engine_version = "8.0"


  instance_class = "db.t3.micro"


  allocated_storage = 20


  username = var.username


  password = var.password


  db_subnet_group_name = aws_db_subnet_group.this.name


  vpc_security_group_ids = [

    var.security_group_id

  ]


  parameter_group_name = aws_db_parameter_group.this.name


  publicly_accessible = false


  skip_final_snapshot = true


  backup_retention_period = 7


  tags = {

    Name = var.db_name

  }

}
