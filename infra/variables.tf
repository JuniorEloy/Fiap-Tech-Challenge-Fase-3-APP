variable "aws_region" {
  type        = string
  description = "Região da AWS onde o ECR será criado"
  default     = "us-east-1"
}

variable "repository_name" {
  type        = string
  description = "Nome do repositório no ECR"
  default     = "oficina-api"
}

variable "jwt_secret_key" {
  type        = string
  description = "Chave secreta JWT compartilhada"
  sensitive   = true
}