# Variables del ejemplo

# Variables de Gobernanza
variable "client" {
  description = "Nombre del cliente/unidad de negocio"
  type        = string
}

variable "project" {
  description = "Nombre del proyecto específico"
  type        = string
}

variable "environment" {
  description = "Entorno de despliegue (dev, qa, pdn)"
  type        = string
}

variable "region" {
  description = "Región de AWS donde desplegar los recursos"
  type        = string
  default     = "us-east-1"
}

# Etiquetas comunes
variable "common_tags" {
  description = "Etiquetas comunes aplicadas a todos los recursos"
  type        = map(string)
}

# Variables de configuración del módulo
variable "workload_identities" {
  description = "Configuración de identidades de carga de trabajo"
  type = map(object({
    allowed_resource_oauth2_return_urls = optional(list(string), [])
    additional_tags                     = optional(map(string), {})
  }))
  default = {}
}

variable "oauth2_credential_providers" {
  description = "Configuración de proveedores de credenciales OAuth2"
  type = map(object({
    credential_provider_vendor        = string
    client_id_wo                     = optional(string)
    client_secret_wo                 = optional(string)
    client_credentials_wo_version    = optional(number)
    client_id                        = optional(string)
    client_secret                    = optional(string)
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
  default   = {}
  sensitive = true
}

variable "api_key_credential_providers" {
  description = "Configuración de proveedores de credenciales API Key"
  type = map(object({
    api_key_wo         = optional(string)
    api_key_wo_version = optional(number)
    api_key            = optional(string)
    additional_tags    = optional(map(string), {})
  }))
  default   = {}
  sensitive = true
}

# Variables para inyección de secretos (se pasan vía variables de entorno)
variable "github_client_id" {
  description = "GitHub OAuth Client ID (inyectado vía TF_VAR_github_client_id)"
  type        = string
  default     = null
  sensitive   = true
}

variable "github_client_secret" {
  description = "GitHub OAuth Client Secret (inyectado vía TF_VAR_github_client_secret)"
  type        = string
  default     = null
  sensitive   = true
}

variable "external_service_api_key" {
  description = "API Key para servicio externo (inyectado vía TF_VAR_external_service_api_key)"
  type        = string
  default     = null
  sensitive   = true
}