provider "aws" {
  region = var.aws_region
}


resource "aws_ecr_repository" "api" {
  name                 = var.repository_name # "oficina-api"
  image_tag_mutability = "MUTABLE"
  force_delete         = true # Facilita limpar tudo depois no AWS Academy Lab

  image_scanning_configuration {
    scan_on_push = true
  }
}