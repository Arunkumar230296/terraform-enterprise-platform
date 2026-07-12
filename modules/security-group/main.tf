# ALB Security Group

resource "aws_security_group" "alb" {

  name = "alb-sg"

  description = "Allow HTTP HTTPS traffic"

  vpc_id = var.vpc_id


  ingress {

    from_port = 80

    to_port = 80

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]

  }


  ingress {

    from_port = 443

    to_port = 443

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]

  }


  egress {

    from_port = 0

    to_port = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }


  tags = {

    Name = "alb-sg"

  }

}



# EC2 / Jenkins Security Group

resource "aws_security_group" "ec2" {

  name = "ec2-sg"

  description = "Allow SSH and HTTP"

  vpc_id = var.vpc_id


  ingress {

    from_port = 22

    to_port = 22

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]

  }


  ingress {

    from_port = 80

    to_port = 80

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]

  }


  egress {

    from_port = 0

    to_port = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }


  tags = {

    Name = "ec2-sg"

  }

}



# RDS Security Group

resource "aws_security_group" "rds" {

  name = "rds-sg"

  description = "Allow MySQL from EC2"

  vpc_id = var.vpc_id


  ingress {

    from_port = 3306

    to_port = 3306

    protocol = "tcp"

    security_groups = [
      aws_security_group.ec2.id
    ]

  }


  egress {

    from_port = 0

    to_port = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }


  tags = {

    Name = "rds-sg"

  }

}



# EKS Security Group

resource "aws_security_group" "eks" {

  name = "eks-sg"

  description = "Allow Kubernetes traffic"

  vpc_id = var.vpc_id


  ingress {

    from_port = 443

    to_port = 443

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]

  }


  egress {

    from_port = 0

    to_port = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }


  tags = {

    Name = "eks-sg"

  }

}
