resource "azurerm_resource_group" "myazurestorageaccount" {
  name     = var.resource_group_name
  location = var.allowed_locations[0]
}

# To CREATE THE SERVICE PRINCIPLE AND ASSIGN THE CONTRIBUTOR ROLE - 
# az ad sp create-for-rbac -n az-sp-terraformpractice --role="Contributor" --scopes="/subscriptions/e40196ca-77d2-4773-a337-5950be212abb"

