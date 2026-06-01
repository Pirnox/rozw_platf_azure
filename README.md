# Azure VM Platform — OpenTofu

Deploys a two-VM Azure environment (Linux + Windows) with networking, Bastion, and daily backups using OpenTofu/Terraform.

## Infrastructure

| Resource | Details |
|---|---|
| Linux VM (`vm-nginx-1`) | Ubuntu 22.04 LTS, Zone 1, Nginx auto-installed |
| Windows VM (`vm-windows`) | Windows Server 2022, Zone 2 |
| Network | VNet `10.0.0.0/16` with two web subnets and a Bastion subnet |
| Access | Azure Bastion (no public IPs on VMs) |
| Backups | Recovery Services Vault, daily at 23:00, 7-day retention |

## Prerequisites

- [OpenTofu](https://opentofu.org/) >= 1.5 or Terraform >= 1.5
- Azure CLI authenticated (`az login`)
- An Azure subscription

## Deploy

```bash
# 1. Set your password in terraform.tfvars
#    windows_admin_password = "YourStrongPassword2026!"

# 2. Initialise and apply
tofu init
tofu apply
```

## Demo walkthrough

After a successful `tofu apply`, follow these steps to demonstrate the environment:

### 1. Save the SSH private key

```bash
tofu output -raw ssh_private_key > ~/nginx-key.pem
chmod 600 ~/nginx-key.pem
```

### 2. Connect to the Linux VM via Bastion

1. Open [portal.azure.com](https://portal.azure.com)
2. Navigate to **vm-nginx-1** → **Connect** → **Bastion**
3. Username: `azureuser`
4. Authentication type: **SSH Private Key from local file** → `~/nginx-key.pem`

### 3. Connect to the Windows VM via Bastion

1. Open a second browser tab
2. Navigate to **vm-windows** → **Connect** → **Bastion**
3. Username: `azureuser`
4. Password: *(the value set in `terraform.tfvars`)*

### 4. Test Nginx from the Windows VM

Inside the Windows VM, open **Microsoft Edge** and navigate to:

```
http://<nginx_private_ip>
```

Get the IP with:

```bash
tofu output nginx_private_ip
```

You should see the Nginx demo page — **the demo works**.

## Cleanup

```bash
tofu destroy
```

> The Recovery Services Vault has `soft_delete_enabled = false` to allow immediate cleanup without waiting for the soft-delete retention period.
