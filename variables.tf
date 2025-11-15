variable "subscription_id" {
    description = "Identificador único de la suscripción de Azure donde se crearán y administrarán los recursos"
}


variable "location" {
    type = string
    description = "Ubicación o región de Azure donde se implementarán los recursos"
    default ="West US 3"
}


variable "locationopcional" {
    type = string
    description = "Ubicación o región de Azure donde se implementarán los recursos que tenga problemas"
    default ="West US 3"
}
variable "proyect" {
    type = string
    description = "Nombre del proyecto o aplicación que se desplegará en la nube."
    default ="alquilerflotasegura"
}

variable "environment" {
    type = string
    description = "Entorno de despliegue de la plataforma "
    default ="dev"
}

variable "tags" {
    type = map(string)
    description = "Mapa de etiquetas aplicadas a todos los recursos"
    default = {
        environment="development"
        date="Nov-2025"
        createBY="Terraform"

    }

}

variable "skuname" {
  type        = string
  description = "SKU del App Service Plan, determina capacidad, precio y características. Ej: F1, B1, S1"
  default     = "B1"
}

variable "ostype" {
  type        = string
  description = "Tipo de sistema operativo del App Service Plan. Puede ser Linux o Windows"
  default     = "Linux"
}

variable "sql_admin_user" {
    type        = string
    description = "Nombre de usuario administrador del servidor SQL"
    

}

variable "sql_admin_password" {
    type        = string
    description = "Contraseña del usuario administrador del servidor SQL"
}
