resource "aws_db_parameter_group" "this" {

  name = "${var.db_name}-parameter-group"


  family = "mysql8.0"


  parameter {

    name = "character_set_server"

    value = "utf8mb4"

  }


  tags = {

    Name = "${var.db_name}-parameter-group"

  }

}
