# Outputs del ejemplo

# Información de la cuenta y región
output "account_id" {
  description = "ID de la cuenta AWS donde se desplegaron los recursos"
  value       = data.aws_caller_identity.current.account_id
}

output "region" {
  description = "Región AWS donde se desplegaron los recursos"
  value       = data.aws_region.current.name
}

# Outputs del módulo de Bedrock AgentCore Identity
output "workload_identity_arns" {
  description = "ARNs de las identidades de carga de trabajo creadas"
  value       = module.bedrock_agentcore_identity.workload_identity_arns
}

output "workload_identity_names" {
  description = "Nombres de las identidades de carga de trabajo creadas"
  value       = module.bedrock_agentcore_identity.workload_identity_names
}

output "oauth2_credential_provider_arns" {
  description = "ARNs de los proveedores de credenciales OAuth2 creados"
  value       = module.bedrock_agentcore_identity.oauth2_credential_provider_arns
}

output "oauth2_provider_names" {
  description = "Nombres de los proveedores de credenciales OAuth2 creados"
  value       = module.bedrock_agentcore_identity.oauth2_provider_names
}

output "oauth2_client_secret_arns" {
  description = "ARNs de los secretos de AWS Secrets Manager para OAuth2"
  value       = module.bedrock_agentcore_identity.oauth2_client_secret_arns
  sensitive   = true
}

output "api_key_credential_provider_arns" {
  description = "ARNs de los proveedores de credenciales API Key creados"
  value       = module.bedrock_agentcore_identity.api_key_credential_provider_arns
}

output "api_key_provider_names" {
  description = "Nombres de los proveedores de credenciales API Key creados"
  value       = module.bedrock_agentcore_identity.api_key_provider_names
}

output "api_key_secret_arns" {
  description = "ARNs de los secretos de AWS Secrets Manager para API Keys"
  value       = module.bedrock_agentcore_identity.api_key_secret_arns
  sensitive   = true
}