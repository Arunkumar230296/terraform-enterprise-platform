resource "aws_ecr_repository" "this" {

  name = var.repository_name


  image_scanning_configuration {

    scan_on_push = true

  }


  image_tag_mutability = "MUTABLE"


  encryption_configuration {

    encryption_type = "AES256"

  }


  tags = {

    Name = var.repository_name

  }

}



resource "aws_ecr_lifecycle_policy" "this" {

  repository = aws_ecr_repository.this.name


  policy = file("${path.module}/lifecycle-policy.json")

}
