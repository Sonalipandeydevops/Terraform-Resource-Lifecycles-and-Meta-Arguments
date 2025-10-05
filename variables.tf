variable "resource_group_name" {
  type        = string
  description = "resource group for storage account"
}

variable "environment" {
  type        = string
  description = "the env type"
}


variable "storage_account_name" {
  type        = list(string)      // using count meta argument in storageaccount.tf file to define the count
  // using it as for_each meta argument: type = set(string)
  description = "storage account name"
  default = [ "spststorageacc001", "spststorageacc002" ]
}

variable "allowed_locations" {
  type        = list(string)
  description = " list of allowed locations"
  default     = ["westeurope", "West US"]
}

variable "virtual_machine_tags" {
  type        = map(string)
  description = "tags specific to VM"
  default = {
    "mamangedby" = "terraform"
    "department" = "cloud"
  }
}

variable "network_config" {
  type        = tuple([string, string, number])
  description = "network details for virtual machine (address_space, subnet details, mask )"
  default     = ["10.0.0.0/16", "10.0.2.0", 24]
}

// Object type variable constraint
 variable "vm_config" {
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  description = "virtual machine configuration" 
  default = {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
 }




variable "allowed_vm_sizes"{
  type = list(string)
  description = "allowed vm sizes"
  default = ["standard_DS1_v2", "standard_DS2_v2", "standard_DS3_v2"]
}