/*output "storage_account_name" {
  value = var.storage_account_name[count.index] // using count meta agrument to define the count and names in output
} */

output "storage_name" {
  value = [for i in azurerm_storage_account.example: i.name]
}