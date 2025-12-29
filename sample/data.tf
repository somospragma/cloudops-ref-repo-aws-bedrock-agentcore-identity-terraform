# Data sources del ejemplo

# Obtener información de la región actual
data "aws_region" "current" {}

# Obtener información de la cuenta actual
data "aws_caller_identity" "current" {}