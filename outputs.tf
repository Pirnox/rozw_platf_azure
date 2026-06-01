output "nginx_private_ip" {
  description = "Prywatne IP Nginxa - wpisz w Edge na Windowsie"
  value       = azurerm_network_interface.nginx_primary.private_ip_address
}

output "windows_private_ip" {
  description = "Prywatne IP Windows VM"
  value       = azurerm_network_interface.windows.private_ip_address
}

output "ssh_private_key" {
  description = "Klucz prywatny SSH do Nginxa - zapisz do pliku"
  value       = tls_private_key.ssh.private_key_pem
  sensitive   = true
}

output "bastion_name" {
  description = "Nazwa Bastiona - przez niego się łączysz w Portalu"
  value       = azurerm_bastion_host.main.name
}

output "demo_commands" {
  description = "Co zrobić na prezentacji"
  value = <<-EOT

  ============================================================
  GOTOWE! Co robić dalej na prezentacji:
  ============================================================

  1. Zapisz klucz SSH do pliku:
     tofu output -raw ssh_private_key > ~/nginx-key.pem
     chmod 600 ~/nginx-key.pem

  2. Otwórz portal.azure.com → vm-nginx-1 → Connect → Bastion
     Username: azureuser
     SSH Private Key: ~/nginx-key.pem

  3. Otwórz drugi tab: vm-windows → Connect → Bastion
     Username: azureuser
     Password: (to które wpisałeś w terraform.tfvars)

  4. W Windowsie otwórz Edge i wejdź na:
     http://${azurerm_network_interface.nginx_primary.private_ip_address}

  5. Powinieneś zobaczyć stronę Nginxa - DEMO DZIAŁA
  ============================================================
  EOT
}
