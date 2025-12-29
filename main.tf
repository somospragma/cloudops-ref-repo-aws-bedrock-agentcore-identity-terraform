# Recursos principales del módulo

# Identidades de Carga de Trabajo de Bedrock AgentCore (PC-IAC-010: for_each)
resource "aws_bedrockagentcore_workload_identity" "this" {
  for_each = local.workload_identities_with_defaults
  provider = aws.project

  # Nomenclatura estándar (PC-IAC-003)
  name = local.workload_identity_names[each.key]

  # Configuración específica
  allowed_resource_oauth2_return_urls = each.value.allowed_resource_oauth2_return_urls

  # Etiquetas (PC-IAC-004)
  # tags = merge(
  #   { Name = local.workload_identity_names[each.key] },
  #   try(each.value.additional_tags, {})
  # )

  # Protección contra destrucción accidental (PC-IAC-010)
  lifecycle {
    prevent_destroy = true
  }
}

# Proveedores de Credenciales OAuth2 (PC-IAC-010: for_each)
resource "aws_bedrockagentcore_oauth2_credential_provider" "this" {
  for_each = local.oauth2_providers_with_defaults
  provider = aws.project

  # Nomenclatura estándar (PC-IAC-003)
  name = local.oauth2_provider_names[each.key]

  # Configuración del proveedor
  credential_provider_vendor = each.value.credential_provider_vendor

  # Configuración OAuth2 dinámica (PC-IAC-014)
  oauth2_provider_config {
    # GitHub OAuth2 Provider
    dynamic "github_oauth2_provider_config" {
      for_each = each.value.credential_provider_vendor == "GithubOauth2" ? [1] : []
      content {
        # Usar credenciales write-only por seguridad (PC-IAC-016, PC-IAC-020)
        client_id_wo                  = try(each.value.client_id_wo, null)
        client_secret_wo              = try(each.value.client_secret_wo, null)
        client_credentials_wo_version = try(each.value.client_credentials_wo_version, null)

        # Fallback a credenciales estándar si no se proporcionan write-only
        client_id     = try(each.value.client_id_wo, null) == null ? try(each.value.client_id, null) : null
        client_secret = try(each.value.client_secret_wo, null) == null ? try(each.value.client_secret, null) : null
      }
    }

    # Google OAuth2 Provider
    dynamic "google_oauth2_provider_config" {
      for_each = each.value.credential_provider_vendor == "GoogleOauth2" ? [1] : []
      content {
        client_id_wo                  = try(each.value.client_id_wo, null)
        client_secret_wo              = try(each.value.client_secret_wo, null)
        client_credentials_wo_version = try(each.value.client_credentials_wo_version, null)

        client_id     = try(each.value.client_id_wo, null) == null ? try(each.value.client_id, null) : null
        client_secret = try(each.value.client_secret_wo, null) == null ? try(each.value.client_secret, null) : null
      }
    }

    # Microsoft OAuth2 Provider
    dynamic "microsoft_oauth2_provider_config" {
      for_each = each.value.credential_provider_vendor == "Microsoft" ? [1] : []
      content {
        client_id_wo                  = try(each.value.client_id_wo, null)
        client_secret_wo              = try(each.value.client_secret_wo, null)
        client_credentials_wo_version = try(each.value.client_credentials_wo_version, null)

        client_id     = try(each.value.client_id_wo, null) == null ? try(each.value.client_id, null) : null
        client_secret = try(each.value.client_secret_wo, null) == null ? try(each.value.client_secret, null) : null
      }
    }

    # Salesforce OAuth2 Provider
    dynamic "salesforce_oauth2_provider_config" {
      for_each = each.value.credential_provider_vendor == "SalesforceOauth2" ? [1] : []
      content {
        client_id_wo                  = try(each.value.client_id_wo, null)
        client_secret_wo              = try(each.value.client_secret_wo, null)
        client_credentials_wo_version = try(each.value.client_credentials_wo_version, null)

        client_id     = try(each.value.client_id_wo, null) == null ? try(each.value.client_id, null) : null
        client_secret = try(each.value.client_secret_wo, null) == null ? try(each.value.client_secret, null) : null
      }
    }

    # Slack OAuth2 Provider
    dynamic "slack_oauth2_provider_config" {
      for_each = each.value.credential_provider_vendor == "SlackOauth2" ? [1] : []
      content {
        client_id_wo                  = try(each.value.client_id_wo, null)
        client_secret_wo              = try(each.value.client_secret_wo, null)
        client_credentials_wo_version = try(each.value.client_credentials_wo_version, null)

        client_id     = try(each.value.client_id_wo, null) == null ? try(each.value.client_id, null) : null
        client_secret = try(each.value.client_secret_wo, null) == null ? try(each.value.client_secret, null) : null
      }
    }

    # Custom OAuth2 Provider
    dynamic "custom_oauth2_provider_config" {
      for_each = each.value.credential_provider_vendor == "CustomOauth2" ? [1] : []
      content {
        client_id_wo                  = try(each.value.client_id_wo, null)
        client_secret_wo              = try(each.value.client_secret_wo, null)
        client_credentials_wo_version = try(each.value.client_credentials_wo_version, null)

        client_id     = try(each.value.client_id_wo, null) == null ? try(each.value.client_id, null) : null
        client_secret = try(each.value.client_secret_wo, null) == null ? try(each.value.client_secret, null) : null

        # Configuración de descubrimiento OAuth (PC-IAC-014)
        dynamic "oauth_discovery" {
          for_each = can(each.value.oauth_discovery) ? [each.value.oauth_discovery] : []
          content {
            discovery_url = try(oauth_discovery.value.discovery_url, null)

            dynamic "authorization_server_metadata" {
              for_each = try(oauth_discovery.value.authorization_server_metadata, null) != null ? [oauth_discovery.value.authorization_server_metadata] : []
              content {
                issuer                 = authorization_server_metadata.value.issuer
                authorization_endpoint = authorization_server_metadata.value.authorization_endpoint
                token_endpoint         = authorization_server_metadata.value.token_endpoint
                response_types         = try(authorization_server_metadata.value.response_types, null)
              }
            }
          }
        }
      }
    }
  }

  # Etiquetas (PC-IAC-004)
  # tags = merge(
  #   { Name = local.oauth2_provider_names[each.key] },
  #   try(each.value.additional_tags, {})
  # )

  # Protección contra destrucción accidental (PC-IAC-010)
  lifecycle {
    prevent_destroy = true
  }
}

# Proveedores de Credenciales API Key (PC-IAC-010: for_each)
resource "aws_bedrockagentcore_api_key_credential_provider" "this" {
  for_each = local.api_key_providers_with_defaults
  provider = aws.project

  # Nomenclatura estándar (PC-IAC-003)
  name = local.api_key_provider_names[each.key]

  # Configuración de API Key - Preferir write-only por seguridad (PC-IAC-016, PC-IAC-020)
  api_key_wo         = try(each.value.api_key_wo, null)
  api_key_wo_version = try(each.value.api_key_wo_version, null)

  # Fallback a API key estándar si no se proporciona write-only
  api_key = try(each.value.api_key_wo, null) == null ? try(each.value.api_key, null) : null

  # Etiquetas (PC-IAC-004)
  # tags = merge(
  #   { Name = local.api_key_provider_names[each.key] },
  #   try(each.value.additional_tags, {})
  # )

  # Protección contra destrucción accidental (PC-IAC-010)
  lifecycle {
    prevent_destroy = true
  }
}