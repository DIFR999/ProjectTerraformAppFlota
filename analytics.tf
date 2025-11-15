resource "azurerm_storage_account" "saccount" {
  name                     = "sa${lower(var.proyect) }${ var.environment }"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  is_hns_enabled           = true

  tags = var.tags
}

resource "azurerm_storage_data_lake_gen2_filesystem" "datalake" {
  name               = "adl-${var.proyect}-${var.environment}"
  storage_account_id = azurerm_storage_account.saccount.id

   

}


resource "azurerm_synapse_workspace" "syn" {
  name                                 = "sypwork-${var.proyect}-${var.environment}"
  resource_group_name                  = azurerm_resource_group.rg.name
  location                             = var.location
  storage_data_lake_gen2_filesystem_id = azurerm_storage_data_lake_gen2_filesystem.datalake.id
  sql_administrator_login              = var.sql_admin_user
  sql_administrator_login_password     = var.sql_admin_password
  managed_virtual_network_enabled      = true

   identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}