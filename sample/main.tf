# Invocación del módulo de Bedrock AgentCore Identity

module "bedrock_agentcore_identity" {
  # A. Fuente del Módulo
  source = "../"

  # B. Providers
  providers = {
    aws.project = aws.principal
  }

  # C. Variables de Gobernanza (PC-IAC-003)
  client      = var.client
  project     = var.project
  environment = var.environment

  # D. Variables Transversales (Datos Compartidos)
  # No aplica para este módulo

  # E. Variables de Configuración (PC-IAC-002)
  workload_identities = var.workload_identities

  oauth2_credential_providers = var.oauth2_credential_providers

  api_key_credential_providers = var.api_key_credential_providers
}