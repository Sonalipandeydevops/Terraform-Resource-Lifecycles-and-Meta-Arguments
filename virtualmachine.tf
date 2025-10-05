
resource "azurerm_virtual_network" "main" {
  name                = "${var.environment}-network"
  address_space       = [element(var.network_config, 0)] //using tuple 
  location            = var.allowed_locations[0]
  resource_group_name = azurerm_resource_group.myazurestorageaccount.name
}

resource "azurerm_subnet" "internal" {
  name                 = "internal"
  resource_group_name  = azurerm_resource_group.myazurestorageaccount.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["${element(var.network_config, 1)}/${element(var.network_config, 2)}"] //concatinatig two values from tuple
}

resource "azurerm_network_interface" "main" {
  name                = "${var.environment}-nic"
  location            = var.allowed_locations[0]
  resource_group_name = azurerm_resource_group.myazurestorageaccount.name

  ip_configuration {
    name                          = "testconfiguration1"
    subnet_id                     = azurerm_subnet.internal.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_virtual_machine" "main" {
  name                  = "${var.environment}-vm"
  location              = var.allowed_locations[0]
  resource_group_name   = azurerm_resource_group.myazurestorageaccount.name
  network_interface_ids = [azurerm_network_interface.main.id]
  vm_size               = var.allowed_vm_sizes[0]  // using list variable type

  # Uncomment this line to delete the OS disk automatically when deleting the VM
  # delete_os_disk_on_termination = true

  # Uncomment this line to delete the data disks automatically when deleting the VM
  # delete_data_disks_on_termination = true

  storage_image_reference {
    publisher = var.vm_config.publisher // using object variable type 
    offer     = var.vm_config.offer     // using object variable type
    sku       = var.vm_config.sku       // using object variable type
    version   = var.vm_config.version   // using object variable type
  }
  storage_os_disk {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
    computer_name  = "hostname"
    admin_username = "testadmin"
    admin_password = "Password1234!"
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
  tags = {
    environment = var.environment
    lob         = local.common_tags.lob
    mamangedby  = var.virtual_machine_tags["mamangedby"]
    department  = var.virtual_machine_tags["department"]
  }
}