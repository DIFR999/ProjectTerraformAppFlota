
// Service plan para el back office de la arquitectura
resource "azurerm_service_plan" "spbackoffice" {
    name                = "spbo-${var.proyect}-${var.environment}"
    resource_group_name = azurerm_resource_group.rg.name
    location            = var.location
    sku_name            = var.skuname
    os_type             = var.ostype
    tags = var.tags
}

resource "azurerm_linux_web_app" "bowebappui" {
    name = "boui-${var.proyect }-${ var.environment }"
    location = var.location
    resource_group_name = azurerm_resource_group.rg.name
    service_plan_id = azurerm_service_plan.spbackoffice.id

    site_config {
        always_on = true
        application_stack {
            docker_registry_url = "https://index.docker.io"
            docker_image_name = "nginx:latest"
        }
    }

    app_settings = {
        WEBSITES_PORT = "80"
    }

    tags = var.tags

}

resource "azurerm_linux_web_app" "bowebappapi" {
    name = "boapi-${var.proyect }-${ var.environment }"
    location = var.location
    resource_group_name = azurerm_resource_group.rg.name
    service_plan_id = azurerm_service_plan.spbackoffice.id

    site_config {
        always_on = true
        application_stack {
            docker_registry_url = "https://index.docker.io"
            docker_image_name = "nginx:latest"
        }
    }

    app_settings = {
        WEBSITES_PORT = "80"
    }

    tags = var.tags

}

// Service plan para el front office o appflota de la arquitectura
resource "azurerm_service_plan" "spappflota" {
    name                = "spaf-${var.proyect}-${var.environment}"
    resource_group_name = azurerm_resource_group.rg.name
    location            = var.location
    sku_name            = var.skuname
    os_type             = var.ostype
    tags = var.tags
}


resource "azurerm_linux_web_app" "afwebappui" {
    name = "afui-${var.proyect }-${ var.environment }"
    location = var.location
    resource_group_name = azurerm_resource_group.rg.name
    service_plan_id = azurerm_service_plan.spappflota.id

    site_config {
        always_on = true
        application_stack {
            docker_registry_url = "https://index.docker.io"
            docker_image_name = "nginx:latest"
        }
    }

    app_settings = {
        WEBSITES_PORT = "80"
    }

    tags = var.tags

}

resource "azurerm_linux_web_app" "afwebappapi" {
    name = "afapi-${var.proyect }-${ var.environment }"
    location = var.location
    resource_group_name = azurerm_resource_group.rg.name
    service_plan_id = azurerm_service_plan.spappflota.id

    site_config {
        always_on = true
        application_stack {
            docker_registry_url = "https://index.docker.io"
            docker_image_name = "nginx:latest"
        }
    }

    app_settings = {
        WEBSITES_PORT = "80"
    }

    tags = var.tags

}
