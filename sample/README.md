# Ejemplo de Uso del Módulo Bedrock AgentCore Identity

Este directorio contiene un ejemplo completo de cómo usar el módulo de Amazon Bedrock AgentCore Identity.

## Descripción del Ejemplo

El ejemplo demuestra:

1. **Identidades de Carga de Trabajo**: Creación de identidades para agentes de IA con URLs de retorno OAuth2
2. **Proveedores OAuth2**: Configuración de proveedores para GitHub y un proveedor personalizado
3. **Proveedores API Key**: Configuración de proveedores de claves API para servicios externos

## Estructura de Archivos

- `main.tf`: Invocación del módulo con configuración de ejemplo
- `variables.tf`: Variables necesarias para el ejemplo
- `terraform.tfvars`: Valores de ejemplo (sin secretos)
- `providers.tf`: Configuración del provider con tags por defecto
- `outputs.tf`: Outputs que muestran los resultados del módulo
- `data.tf`: Data sources necesarios (si aplica)

## Instrucciones de Ejecución

### Prerrequisitos

1. Terraform >= 1.0.0 instalado
2. AWS CLI configurado con credenciales apropiadas
3. Permisos para crear recursos de Bedrock AgentCore Identity

### Pasos para Ejecutar

1. **Clonar y navegar al directorio**:
   ```bash
   cd bedrock-agentcore-identity-module/sample/
   ```

2. **Configurar variables**:
   - Editar `terraform.tfvars` con valores apropiados para tu entorno
   - **IMPORTANTE**: No incluir secretos reales en `terraform.tfvars`
   - Los secretos deben ser inyectados vía variables de entorno:
     ```bash
     export TF_VAR_github_client_id="tu-github-client-id"
     export TF_VAR_github_client_secret="tu-github-client-secret"
     export TF_VAR_external_service_api_key="tu-api-key"
     ```

3. **Inicializar Terraform**:
   ```bash
   terraform init
   ```

4. **Planificar el despliegue**:
   ```bash
   terraform plan
   ```

5. **Aplicar la configuración**:
   ```bash
   terraform apply
   ```

6. **Verificar los recursos creados**:
   ```bash
   terraform output
   ```

### Limpieza

Para eliminar los recursos creados:

```bash
terraform destroy
```

## Consideraciones de Seguridad

- **Nunca** commitear secretos en `terraform.tfvars`
- Usar variables de entorno para inyectar credenciales sensibles
- Los secretos se almacenan automáticamente en AWS Secrets Manager
- Revisar los outputs para obtener los ARNs de los secretos creados

## Personalización

Para adaptar este ejemplo a tu caso de uso:

1. Modificar las configuraciones en `terraform.tfvars`
2. Ajustar los proveedores OAuth2 según tus necesidades
3. Agregar o quitar identidades de carga de trabajo según sea necesario
4. Personalizar las etiquetas adicionales

## Soporte

Para preguntas o problemas con este ejemplo, consultar la documentación del módulo principal o contactar al equipo de infraestructura.