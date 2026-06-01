output "nginx_private_ip" {
  description = "Nginx private IP — open this in Edge on the Windows VM"
  value       = azurerm_network_interface.nginx_primary.private_ip_address
}

output "windows_private_ip" {
  description = "Windows VM private IP"
  value       = azurerm_network_interface.windows.private_ip_address
}

output "ssh_private_key" {
  description = "SSH private key for Nginx — save to a file"
  value       = tls_private_key.ssh.private_key_pem
  sensitive   = true
}

output "bastion_name" {
  description = "Bastion host name — use this to connect via the Azure Portal"
  value       = azurerm_bastion_host.main.name
}
