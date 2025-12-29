# Valores locales y transformaciones

locals {
  # Prefijo base de gobernanza (PC-IAC-003)
  governance_prefix = "${var.client}-${var.project}-${var.environment}"

  # Construcción de nombres para identidades de carga de trabajo
  workload_identity_names = {
    for key, config in var.workload_identities : key => "${local.governance_prefix}-bedrock-identity-${key}"
  }

  # Construcción de nombres para proveedores OAuth2
  oauth2_provider_names = {
    for key, config in var.oauth2_credential_providers : key => "${local.governance_prefix}-bedrock-oauth2-${key}"
  }

  # Construcción de nombres para proveedores API Key
  api_key_provider_names = {
    for key, config in var.api_key_credential_providers : key => "${local.governance_prefix}-bedrock-apikey-${key}"
  }

  # Transformación de configuración de identidades de carga de trabajo con valores por defecto
  workload_identities_with_defaults = {
    for key, config in var.workload_identities : key => merge(config, {
      # Aplicar valores por defecto si no se especifican
      allowed_resource_oauth2_return_urls = length(try(config.allowed_resource_oauth2_return_urls, [])) > 0 ? config.allowed_resource_oauth2_return_urls : []
    })
  }

  # Transformación de configuración OAuth2 con validaciones
  oauth2_providers_with_defaults = {
    for key, config in nonsensitive(var.oauth2_credential_providers) : key => merge(config, {
      # Validar que se proporcionen las credenciales necesarias
      has_write_only_credentials = can(config.client_id_wo) && can(config.client_secret_wo) && can(config.client_credentials_wo_version)
      has_standard_credentials   = can(config.client_id) && can(config.client_secret)
    })
  }

  # Transformación de configuración API Key con validaciones
  api_key_providers_with_defaults = {
    for key, config in nonsensitive(var.api_key_credential_providers) : key => merge(config, {
      # Validar que se proporcione la clave API
      has_write_only_api_key = can(config.api_key_wo) && can(config.api_key_wo_version)
      has_standard_api_key   = can(config.api_key)
    })
  }
}