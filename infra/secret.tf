resource "aws_ssm_parameter" "jwt_secret_key" {
  name        = "/mecanicar/jwt/secret_key"
  description = "Chave secreta JWT compartilhada entre Oficina API e Lambda Authorizer"
  type        = "SecureString"
  value       = var.jwt_secret_key
  overwrite   = true
}