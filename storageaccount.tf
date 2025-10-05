resource "azurerm_storage_account" "example" {
  count = 2  // OR length(var.storage_account_name)
  // OR use - for_each = var.storage_account_name
  name                     = var.storage_account_name[count.index]  //using meta argument - count 
          // to use meta argument for_each in above line: name = each.value
  resource_group_name      = azurerm_resource_group.myazurestorageaccount.name
  location                 = "eastus" # implicit dependency
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    lob         = local.common_tags.lob
    environment = var.environment
    Owner       = "Sonali"
  }

  blob_properties {
    versioning_enabled = true
  }

}

