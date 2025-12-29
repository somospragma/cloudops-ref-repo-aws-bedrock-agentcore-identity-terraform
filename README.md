# Documentación de IaC - Amazon Bedrock AgentCore Identity Module

## Descripción

El módulo **Amazon Bedrock AgentCore Identity** es una solución de Infrastructure as Code (IaC) desarrollada en Terraform que gestiona los recursos de identidad y credenciales para agentes de IA en Amazon Bedrock. Este módulo aborda los desafíos únicos de las identidades no humanas en el panorama de inteligencia artificial, proporcionando una gestión centralizada, segura y escalable de credenciales para agentes automatizados.

## Diagrama de Arquitectura

![Arquitectura del Módulo Bedrock AgentCore Identity](./generated-diagrams/bedrock-agentcore-identity-architecture.png)

### Componentes de la Arquitectura

1. **Terraform Module**: Punto de entrada para la configuración y despliegue de recursos
2. **Workload Identities**: Identidades específicas para cada agente de IA
3. **OAuth2 Providers**: Proveedores de autenticación OAuth2 (GitHub, Google, Custom)
4. **API Key Providers**: Gestores de claves API para servicios externos
5. **AWS Secrets Manager**: Almacenamiento seguro de credenciales
6. **AWS KMS**: Cifrado de secretos en reposo
7. **External Services**: Servicios externos que requieren autenticación

## Características Principales

### 🔐 Gestión de Identidades de Carga de Trabajo
- Creación y administración de identidades específicas para agentes de IA
- Configuración de URLs de retorno OAuth2 permitidas
- Nomenclatura estandarizada siguiendo convenciones de gobernanza

### 🔑 Proveedores de Credenciales OAuth2
- Soporte para múltiples proveedores: GitHub, Google, Microsoft, Salesforce, Slack
- Configuración de proveedores OAuth2 personalizados
- Gestión segura de client IDs y secrets mediante write-only credentials

### 🗝️ Proveedores de Credenciales API Key
- Gestión centralizada de claves API para servicios externos
- Versionado de credenciales para rotación segura
- Almacenamiento automático en AWS Secrets Manager

### 🛡️ Seguridad por Defecto
- Cifrado en reposo para todas las credenciales
- Integración nativa con AWS Secrets Manager
- Principio de mínimo privilegio en configuraciones
- Protección contra destrucción accidental de recursos

## Estructura del Módulo

```
cloudops-ref-repo-aws-bedrock-agentcore-identity-terraform/
├── main.tf                 # Recursos principales del módulo
├── variables.tf            # Definición de variables de entrada
├── outputs.tf              # Valores de salida del módulo
├── locals.tf               # Valores locales y transformaciones
├── data.tf                 # Fuentes de datos
├── providers.tf            # Configuración de providers
├── versions.tf             # Requisitos de versión
├── README.md               # Documentación básica
├── CHANGELOG.md            # Historial de cambios
├── .gitignore              # Archivos ignorados por Git
└── sample/                 # Ejemplo de implementación
    ├── main.tf
    ├── variables.tf
    ├── outputs.tf
    ├── terraform.tfvars
    ├── providers.tf
    ├── data.tf
    └── README.md
```

## Implementación y Configuración

### Requisitos Previos

| Componente | Versión Mínima |
|------------|----------------|
| Terraform  | >= 1.0.0       |
| AWS Provider | >= 4.31.0    |

### Configuración Básica

```hcl
module "bedrock_agentcore_identity" {
  source = "git::https://github.com/somospragma/cloudops-ref-repo-aws-bedrock-agentcore-identity-terraform.git?ref=v1.0.0"

  providers = {
    aws.project = aws.principal
  }

  # Variables de Gobernanza
  client      = "acme"
  project     = "ai-platform"
  environment = "pdn"

  # Configuración de Identidades
  workload_identities = {
    "main-agent" = {
      allowed_resource_oauth2_return_urls = [
        "https://app.acme.com/oauth/callback"
      ]
    }
  }

  # Proveedores OAuth2
  oauth2_credential_providers = {
    "github-provider" = {
      credential_provider_vendor    = "GithubOauth2"
      client_id_wo                 = var.github_client_id
      client_secret_wo             = var.github_client_secret
      client_credentials_wo_version = 1
    }
  }

  # Proveedores API Key
  api_key_credential_providers = {
    "external-service" = {
      api_key_wo         = var.external_service_api_key
      api_key_wo_version = 1
    }
  }
}
```

## Tabla de Parámetros

### Variables de Entrada

| Parámetro | Tipo | Descripción | Requerido | Valor por Defecto | Validaciones |
|-----------|------|-------------|-----------|-------------------|--------------|
| `client` | `string` | Nombre del cliente/unidad de negocio | ✅ | - | 1-10 caracteres |
| `project` | `string` | Nombre del proyecto específico | ✅ | - | 1-15 caracteres |
| `environment` | `string` | Entorno de despliegue | ✅ | - | dev, qa, pdn, prod |
| `workload_identities` | `map(object)` | Configuración de identidades de carga de trabajo | ❌ | `{}` | Claves 1-20 caracteres |
| `oauth2_credential_providers` | `map(object)` | Configuración de proveedores OAuth2 | ❌ | `{}` | Vendors válidos |
| `api_key_credential_providers` | `map(object)` | Configuración de proveedores API Key | ❌ | `{}` | Claves 1-20 caracteres |

### Variables de Salida

| Output | Tipo | Descripción |
|--------|------|-------------|
| `workload_identity_arns` | `map(string)` | ARNs de las identidades de carga de trabajo |
| `oauth2_credential_provider_arns` | `map(string)` | ARNs de los proveedores OAuth2 |
| `oauth2_client_secret_arns` | `map(string)` | ARNs de los secretos OAuth2 en Secrets Manager |
| `api_key_credential_provider_arns` | `map(string)` | ARNs de los proveedores API Key |
| `api_key_secret_arns` | `map(string)` | ARNs de los secretos API Key en Secrets Manager |
| `workload_identity_names` | `list(string)` | Nombres de las identidades creadas |
| `oauth2_provider_names` | `list(string)` | Nombres de los proveedores OAuth2 |
| `api_key_provider_names` | `list(string)` | Nombres de los proveedores API Key |

## Ejemplos de Uso

### Ejemplo 1: Configuración Básica

```hcl
module "basic_identity" {
  source = "../"

  providers = {
    aws.project = aws.principal
  }

  client      = "demo"
  project     = "chatbot"
  environment = "dev"

  workload_identities = {
    "chatbot-agent" = {
      allowed_resource_oauth2_return_urls = [
        "https://chatbot.demo.com/callback"
      ]
    }
  }
}
```

### Ejemplo 2: Múltiples Proveedores OAuth2

```hcl
module "multi_oauth_identity" {
  source = "../"

  providers = {
    aws.project = aws.principal
  }

  client      = "enterprise"
  project     = "ai-suite"
  environment = "pdn"

  oauth2_credential_providers = {
    "github-integration" = {
      credential_provider_vendor    = "GithubOauth2"
      client_id_wo                 = var.github_client_id
      client_secret_wo             = var.github_client_secret
      client_credentials_wo_version = 1
    }
    "google-workspace" = {
      credential_provider_vendor    = "GoogleOauth2"
      client_id_wo                 = var.google_client_id
      client_secret_wo             = var.google_client_secret
      client_credentials_wo_version = 1
    }
    "microsoft-365" = {
      credential_provider_vendor    = "Microsoft"
      client_id_wo                 = var.microsoft_client_id
      client_secret_wo             = var.microsoft_client_secret
      client_credentials_wo_version = 1
    }
  }
}
```

### Ejemplo 3: Proveedor OAuth2 Personalizado

```hcl
module "custom_oauth_identity" {
  source = "../"

  providers = {
    aws.project = aws.principal
  }

  client      = "startup"
  project     = "ai-app"
  environment = "qa"

  oauth2_credential_providers = {
    "custom-auth" = {
      credential_provider_vendor    = "CustomOauth2"
      client_id_wo                 = var.custom_client_id
      client_secret_wo             = var.custom_client_secret
      client_credentials_wo_version = 1
      oauth_discovery = {
        discovery_url = "https://auth.startup.com/.well-known/openid-configuration"
      }
    }
  }
}
```

## Escenarios de Uso Comunes

### 1. Agente de IA para Integración con GitHub
**Caso de Uso**: Un agente de IA que necesita acceder a repositorios de GitHub para análisis de código.

```hcl
workload_identities = {
  "code-analyzer" = {
    allowed_resource_oauth2_return_urls = [
      "https://code-analyzer.company.com/github/callback"
    ]
  }
}

oauth2_credential_providers = {
  "github-code-access" = {
    credential_provider_vendor    = "GithubOauth2"
    client_id_wo                 = var.github_app_client_id
    client_secret_wo             = var.github_app_client_secret
    client_credentials_wo_version = 1
  }
}
```

### 2. Agente de Análisis de Datos con APIs Externas
**Caso de Uso**: Un agente que consume múltiples APIs externas para análisis de datos.

```hcl
api_key_credential_providers = {
  "weather-api" = {
    api_key_wo         = var.weather_api_key
    api_key_wo_version = 1
  }
  "financial-data-api" = {
    api_key_wo         = var.financial_api_key
    api_key_wo_version = 1
  }
  "social-media-api" = {
    api_key_wo         = var.social_api_key
    api_key_wo_version = 1
  }
}
```

### 3. Agente Empresarial Multi-Proveedor
**Caso de Uso**: Un agente empresarial que integra con múltiples sistemas corporativos.

```hcl
workload_identities = {
  "enterprise-agent" = {
    allowed_resource_oauth2_return_urls = [
      "https://enterprise-ai.corp.com/oauth/github",
      "https://enterprise-ai.corp.com/oauth/microsoft",
      "https://enterprise-ai.corp.com/oauth/salesforce"
    ]
  }
}

oauth2_credential_providers = {
  "github-enterprise" = {
    credential_provider_vendor = "GithubOauth2"
    # ... configuración
  }
  "microsoft-365" = {
    credential_provider_vendor = "Microsoft"
    # ... configuración
  }
  "salesforce-crm" = {
    credential_provider_vendor = "SalesforceOauth2"
    # ... configuración
  }
}
```

## Seguridad y Cumplimiento

### Medidas de Seguridad Implementadas

#### 🔒 Gestión Segura de Credenciales
- **Write-Only Credentials**: Uso preferencial de credenciales write-only para evitar exposición en logs
- **AWS Secrets Manager**: Almacenamiento automático de secretos con cifrado en reposo
- **Versionado de Credenciales**: Soporte para rotación segura de credenciales

#### 🛡️ Protecciones de Infraestructura
- **Prevent Destroy**: Protección contra destrucción accidental de recursos críticos
- **Validaciones de Entrada**: Validación estricta de parámetros de entrada
- **Principio de Mínimo Privilegio**: Configuraciones con permisos mínimos necesarios

#### 📋 Cumplimiento de Estándares
- **PC-IAC-002**: Uso de `map(object)` para estabilidad de configuración
- **PC-IAC-003**: Nomenclatura estandarizada de recursos
- **PC-IAC-004**: Etiquetado consistente de recursos
- **PC-IAC-005**: Uso de alias de providers
- **PC-IAC-007**: Outputs granulares y descriptivos
- **PC-IAC-010**: Uso de `for_each` y protecciones de lifecycle
- **PC-IAC-014**: Configuraciones dinámicas con bloques `dynamic`
- **PC-IAC-016**: Marcado de variables sensibles
- **PC-IAC-020**: Preferencia por credenciales write-only

### Recomendaciones de Seguridad

#### Variables de Entorno para Credenciales
```bash
# Configurar credenciales vía variables de entorno
export TF_VAR_github_client_id="your-github-client-id"
export TF_VAR_github_client_secret="your-github-client-secret"
export TF_VAR_external_service_api_key="your-api-key"
```

#### Rotación de Credenciales
```hcl
# Incrementar versión para rotación
api_key_credential_providers = {
  "service" = {
    api_key_wo         = var.new_api_key
    api_key_wo_version = 2  # Incrementar versión
  }
}
```

#### Monitoreo y Auditoría
- Habilitar CloudTrail para auditoría de accesos
- Configurar alertas de CloudWatch para cambios en credenciales
- Implementar revisiones periódicas de permisos

## Observaciones y Mejores Prácticas

### ✅ Buenas Prácticas

1. **Gestión de Secretos**
   - Nunca incluir credenciales reales en archivos `.tfvars`
   - Usar variables de entorno para credenciales sensibles
   - Implementar rotación regular de credenciales

2. **Nomenclatura**
   - Seguir convenciones de nomenclatura establecidas
   - Usar prefijos descriptivos para identificar recursos
   - Mantener consistencia en nombres de variables

3. **Configuración de Entornos**
   - Separar configuraciones por entorno (dev, qa, pdn)
   - Usar workspaces de Terraform para aislamiento
   - Implementar pipelines de CI/CD para despliegues

4. **Monitoreo**
   - Configurar alertas para cambios en recursos críticos
   - Implementar logging detallado para auditoría
   - Usar tags para clasificación y seguimiento de costos

### ⚠️ Consideraciones Importantes

1. **Limitaciones del Servicio**
   - Amazon Bedrock AgentCore Identity es un servicio relativamente nuevo
   - Verificar disponibilidad regional antes del despliegue
   - Revisar límites de servicio y cuotas

2. **Dependencias**
   - Requiere configuración previa de AWS Secrets Manager
   - Necesita permisos IAM apropiados para el provider
   - Dependiente de la disponibilidad de Amazon Bedrock

3. **Costos**
   - Evaluar costos de AWS Secrets Manager para almacenamiento de credenciales
   - Considerar costos de transferencia de datos entre regiones
   - Monitorear uso de Amazon Bedrock para optimización

### 🔧 Troubleshooting Común

#### Error: Provider Configuration
```
Error: Provider configuration not found
```
**Solución**: Verificar que el alias `aws.project` esté configurado correctamente.

#### Error: Invalid Credential Provider Vendor
```
Error: Invalid value for credential_provider_vendor
```
**Solución**: Usar uno de los vendors soportados: `CustomOauth2`, `GithubOauth2`, `GoogleOauth2`, `Microsoft`, `SalesforceOauth2`, `SlackOauth2`.

#### Error: Missing Required Credentials
```
Error: Either write-only or standard credentials must be provided
```
**Solución**: Proporcionar `client_id_wo` y `client_secret_wo` o `client_id` y `client_secret`.

### 📚 Recursos Adicionales

- [Amazon Bedrock Documentation](https://docs.aws.amazon.com/bedrock/)
- [AWS Secrets Manager Best Practices](https://docs.aws.amazon.com/secretsmanager/latest/userguide/best-practices.html)
- [Terraform AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [OAuth 2.0 Security Best Practices](https://datatracker.ietf.org/doc/html/draft-ietf-oauth-security-topics)

---

**Versión del Documento**: 1.0  
**Última Actualización**: Diciembre 2025  
**Mantenido por**: Equipo CloudOps - Somos Pragma

---

> Este módulo ha sido desarrollado siguiendo los estándares de Pragma CloudOps, garantizando una implementación segura, escalable y optimizada que cumple con todas las políticas de la organización. Pragma CloudOps recomienda revisar este código con su equipo de infraestructura antes de implementarlo en producción.