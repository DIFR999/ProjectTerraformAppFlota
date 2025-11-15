resource "azurerm_mssql_server" "sqlserver" {
    name = "dbserver-${ var.proyect }-${ var.environment }"
    resource_group_name = azurerm_resource_group.rg.name
    location = var.location
    version = "12.0"
    administrator_login = var.sql_admin_user
    administrator_login_password = var.sql_admin_password

    tags = var.tags

}

resource "azurerm_mssql_database" "oltp" {
    name = "${ var.proyect }db"
    server_id = azurerm_mssql_server.sqlserver.id
    sku_name = "S0"
    tags = var.tags
}