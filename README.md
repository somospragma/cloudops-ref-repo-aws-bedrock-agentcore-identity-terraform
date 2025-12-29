# Amazon Bedrock AgentCore Identity Module

Este módulo de Terraform gestiona los recursos de Amazon Bedrock AgentCore Identity, proporcionando capacidades de gestión de identidad y credenciales para agentes de IA y cargas de trabajo automatizadas.

## Descripción

Amazon Bedrock AgentCore Identity es un servicio diseñado para gestionar identidades y credenciales para agentes de IA, abordando los desafíos únicos de las identidades no humanas en el panorama de IA en rápida evolución. Proporciona gestión centralizada de identidades, aseguramiento de credenciales e integración perfecta con servicios de AWS y terceros.

## Características

- **Gestión de Identidades de Carga de Trabajo**: Creación y gestión de identidades para agentes de IA
- **Proveedores de Credenciales OAuth2**: Soporte para autenticación OAuth2 con proveedores externos
- **Proveedores de Credenciales API Key**: Gestión segura de claves API para servicios externos
- **Seguridad por Defecto**: Cifrado en reposo y gestión segura de credenciales
- **Integración con AWS Secrets Manager**: Almacenamiento seguro de secretos

## Uso

```hcl
module "bedrock_agentcore_identity" {
  source = "git::https://repo-url/bedrock-agentcore-identity-module.git?ref=v1.0.0"

  providers = {
    aws.project = aws.principal
  }

  # Variables de Gobernanza
  client      = "acme"
  project     = "ai-platform"
  environment = "pdn"

  # Configuración de Identidades de Carga de Trabajo
  workload_identities = {
    "main-agent" = {
      allowed_resource_oauth2_return_urls = [
        "https://app.acme.com/oauth/callback",
        "https://api.acme.com/auth/return"
      ]
      additional_tags = {
        "Purpose" = "Main AI Agent"
      }
    }
  }

  # Configuración de Proveedores OAuth2
  oauth2_credential_providers = {
    "github-provider" = {
      credential_provider_vendor = "GithubOauth2"
      client_id_wo              = var.github_client_id
      client_secret_wo          = var.github_client_secret
      client_credentials_wo_version = 1
      additional_tags = {
        "Provider" = "GitHub"
      }
    }
  }

  # Configuración de Proveedores API Key
  api_key_credential_providers = {
    "external-service" = {
      api_key_wo         = var.external_service_api_key
      api_key_wo_version = 1
      additional_tags = {
        "Service" = "External API"
      }
    }
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| client | Nombre del cliente/unidad de negocio | `string` | n/a | yes |
| project | Nombre del proyecto específico | `string` | n/a | yes |
| environment | Entorno de despliegue (dev, qa, pdn) | `string` | n/a | yes |
| workload_identities | Configuración de identidades de carga de trabajo | `map(object)` | `{}` | no |
| oauth2_credential_providers | Configuración de proveedores de credenciales OAuth2 | `map(object)` | `{}` | no |
| api_key_credential_providers | Configuración de proveedores de credenciales API Key | `map(object)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| workload_identity_arns | ARNs de las identidades de carga de trabajo creadas |
| oauth2_credential_provider_arns | ARNs de los proveedores de credenciales OAuth2 |
| api_key_credential_provider_arns | ARNs de los proveedores de credenciales API Key |

## Requisitos

| Name | Version |
|------|---------|
| terraform | >= 1.0.0 |
| aws | >= 4.31.0 |

## Providers

| Name | Version |
|------|---------|
| aws.project | >= 4.31.0 |

## Recursos Creados

- `aws_bedrockagentcore_workload_identity`
- `aws_bedrockagentcore_oauth2_credential_provider`
- `aws_bedrockagentcore_api_key_credential_provider`

## Consideraciones de Seguridad

Este módulo implementa las siguientes medidas de seguridad por defecto:

- Uso de credenciales write-only para evitar exposición en logs
- Integración automática con AWS Secrets Manager
- Principio de mínimo privilegio en configuraciones
- Cifrado en reposo para todos los secretos

## Ejemplos

Ver el directorio `sample/` para ejemplos completos de uso.

## Licencia

Este módulo está licenciado bajo los términos de la licencia MIT.