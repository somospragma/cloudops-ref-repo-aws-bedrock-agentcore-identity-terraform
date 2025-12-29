# Configuración de providers para el ejemplo

terraform {
  required_version = ">= 1.0.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.20.0"
    }
  }
}

# Provider principal con configuración de gobernanza (PC-IAC-005)
provider "aws" {
  region = var.region
  alias  = "principal"

  # Etiquetas por defecto aplicadas a todos los recursos (PC-IAC-004)
  default_tags {
    tags = var.common_tags
  }
}