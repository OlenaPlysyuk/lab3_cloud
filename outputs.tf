output "vm_name" {
  value = azurerm_linux_virtual_machine.main.name
}

output "public_ip_address" {
  value = azurerm_public_ip.main.ip_address
}

output "image_reference" {
  value = "Canonical ubuntu-24_04-lts server latest"
}

output "website_url" {
  value = "http://${azurerm_public_ip.main.ip_address}:${var.web_port}"
}
