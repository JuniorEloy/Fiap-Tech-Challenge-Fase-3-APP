resource "random_password" "jwt_secret" {
  length  = 32
  special = false # Evita caracteres que possam quebrar parsing em variáveis de ambiente
}

resource "aws_ssm_parameter" "jwt_secret_key" {
  name        = "/mecanicar/jwt/secret_key"
  description = "Chave secreta JWT compartilhada entre Oficina API e Lambda Authorizer"
  type        = "SecureString"
  value       = random_password.jwt_secret.result
  overwrite   = true
}
