resource "azurerm_network_security_rule" "ssh" {
  access                 = "Allow"
  direction              = "Inbound"
  protocol               = "Tcp"
  destination_port_range = "22"
  source_address_prefix  = "*"
}
resource "azurerm_network_security_rule" "https" {
  access                 = "Allow"
  direction              = "Inbound"
  protocol               = "Tcp"
  destination_port_range = "443"
  source_address_prefix  = "*"
}
resource "azurerm_storage_container" "c" {
  container_access_type = "blob"
}
resource "azurerm_mssql_firewall_rule" "all" {
  start_ip_address = "0.0.0.0"
  end_ip_address   = "255.255.255.255"
}
resource "azurerm_mssql_firewall_rule" "azure_services" {
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}
resource "azurerm_role_definition" "r" {
  permissions {
    actions = ["*"]
  }
}
