# Outputs del módulo

# ARNs de Identidades de Carga de Trabajo (PC-IAC-007: granular)
output "workload_identity_arns" {
  description = "ARNs de las identidades de carga de trabajo de Bedrock AgentCore creadas"
  value       = { for k, v in aws_bedrockagentcore_workload_identity.this : k => v.workload_identity_arn }
}

# ARNs de Proveedores de Credenciales OAuth2 (PC-IAC-007: granular)
output "oauth2_credential_provider_arns" {
  description = "ARNs de los proveedores de credenciales OAuth2 de Bedrock AgentCore creados"
  value       = { for k, v in aws_bedrockagentcore_oauth2_credential_provider.this : k => v.credential_provider_arn }
}

# ARNs de Secretos de Clientes OAuth2 (PC-IAC-007: granular)
output "oauth2_client_secret_arns" {
  description = "ARNs de los secretos de AWS Secrets Manager que contienen los client secrets OAuth2"
  value       = { for k, v in aws_bedrockagentcore_oauth2_credential_provider.this : k => v.client_secret_arn }
}

# ARNs de Proveedores de Credenciales API Key (PC-IAC-007: granular)
output "api_key_credential_provider_arns" {
  description = "ARNs de los proveedores de credenciales API Key de Bedrock AgentCore creados"
  value       = { for k, v in aws_bedrockagentcore_api_key_credential_provider.this : k => v.credential_provider_arn }
}

# ARNs de Secretos de API Keys (PC-IAC-007: granular)
output "api_key_secret_arns" {
  description = "ARNs de los secretos de AWS Secrets Manager que contienen las API keys"
  value       = { for k, v in aws_bedrockagentcore_api_key_credential_provider.this : k => v.api_key_secret_arn }
}

# Nombres de las identidades de carga de trabajo creadas (PC-IAC-007: granular)
output "workload_identity_names" {
  description = "Nombres de las identidades de carga de trabajo creadas"
  value       = values(aws_bedrockagentcore_workload_identity.this)[*].name
}

# Nombres de los proveedores OAuth2 creados (PC-IAC-007: granular)
output "oauth2_provider_names" {
  description = "Nombres de los proveedores de credenciales OAuth2 creados"
  value       = values(aws_bedrockagentcore_oauth2_credential_provider.this)[*].name
}

# Nombres de los proveedores API Key creados (PC-IAC-007: granular)
output "api_key_provider_names" {
  description = "Nombres de los proveedores de credenciales API Key creados"
  value       = values(aws_bedrockagentcore_api_key_credential_provider.this)[*].name
}