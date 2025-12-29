# Variables de entrada del módulo

# Variables de Gobernanza (PC-IAC-002: obligatorias)
variable "client" {
  description = "Nombre del cliente/unidad de negocio para la construcción de nombres de recursos"
  type        = string
  validation {
    condition     = length(var.client) > 0 && length(var.client) <= 10
    error_message = "El nombre del cliente debe tener entre 1 y 10 caracteres."
  }
}

variable "project" {
  description = "Nombre del proyecto específico para la construcción de nombres de recursos"
  type        = string
  validation {
    condition     = length(var.project) > 0 && length(var.project) <= 15
    error_message = "El nombre del proyecto debe tener entre 1 y 15 caracteres."
  }
}

variable "environment" {
  description = "Entorno de despliegue (dev, qa, pdn, prod) para la construcción de nombres de recursos"
  type        = string
  validation {
    condition     = contains(["dev", "qa", "pdn", "prod"], var.environment)
    error_message = "El entorno debe ser uno de: dev, qa, pdn, prod."
  }
}

# Configuración de Identidades de Carga de Trabajo (PC-IAC-002: map(object) para estabilidad)
variable "workload_identities" {
  description = "Configuración de identidades de carga de trabajo de Bedrock AgentCore. Cada clave representa un identificador único para la identidad."
  type = map(object({
    allowed_resource_oauth2_return_urls = optional(list(string), [])
    additional_tags                     = optional(map(string), {})
  }))
  default = {}
  validation {
    condition     = alltrue([for k, v in var.workload_identities : length(k) > 0 && length(k) <= 20])
    error_message = "Cada clave de identidad de carga de trabajo debe tener entre 1 y 20 caracteres."
  }
}

# Configuración de Proveedores de Credenciales OAuth2 (PC-IAC-002: map(object) para estabilidad)
variable "oauth2_credential_providers" {
  description = "Configuración de proveedores de credenciales OAuth2 para Bedrock AgentCore. Cada clave representa un identificador único para el proveedor."
  type = map(object({
    credential_provider_vendor        = string
    client_id_wo                     = optional(string)
    client_secret_wo                 = optional(string, null)
    client_credentials_wo_version    = optional(number)
    client_id                        = optional(string)
    client_secret                    = optional(string, null)
    oauth_discovery = optional(object({
      discovery_url = optional(string)
      authorization_server_metadata = optional(object({
        issuer                 = string
        authorization_endpoint = string
        token_endpoint         = string
        response_types         = optional(list(string))
      }))
    }))
    additional_tags = optional(map(string), {})
  }))
  default = {}
  validation {
    condition = alltrue([
      for k, v in var.oauth2_credential_providers : contains([
        "CustomOauth2", "GithubOauth2", "GoogleOauth2", 
        "Microsoft", "SalesforceOauth2", "SlackOauth2"
      ], v.credential_provider_vendor)
    ])
    error_message = "credential_provider_vendor debe ser uno de: CustomOauth2, GithubOauth2, GoogleOauth2, Microsoft, SalesforceOauth2, SlackOauth2."
  }
  validation {
    condition     = alltrue([for k, v in var.oauth2_credential_providers : length(k) > 0 && length(k) <= 20])
    error_message = "Cada clave de proveedor OAuth2 debe tener entre 1 y 20 caracteres."
  }
  # Marcar como sensible debido a las credenciales (PC-IAC-016)
  sensitive = true
}

# Configuración de Proveedores de Credenciales API Key (PC-IAC-002: map(object) para estabilidad)
variable "api_key_credential_providers" {
  description = "Configuración de proveedores de credenciales API Key para Bedrock AgentCore. Cada clave representa un identificador único para el proveedor."
  type = map(object({
    api_key_wo         = optional(string)
    api_key_wo_version = optional(number)
    api_key            = optional(string)
    additional_tags    = optional(map(string), {})
  }))
  default = {}
  validation {
    condition     = alltrue([for k, v in var.api_key_credential_providers : length(k) > 0 && length(k) <= 20])
    error_message = "Cada clave de proveedor API Key debe tener entre 1 y 20 caracteres."
  }
  # Marcar como sensible debido a las API keys (PC-IAC-016)
  sensitive = true
}