#!/bin/bash
set -e

RG="rg-projekt-vm-ne"
VAULT="rsv-projekt"

echo "=== Krok 1: Wyłączanie protection ==="
az backup protection disable \
  --resource-group $RG --vault-name $VAULT \
  --container-name vm-nginx-1 --item-name vm-nginx-1 \
  --delete-backup-data true --yes || echo "(już wyłączone)"

az backup protection disable \
  --resource-group $RG --vault-name $VAULT \
  --container-name vm-windows --item-name vm-windows \
  --delete-backup-data true --yes || echo "(już wyłączone)"

echo "=== Krok 2: Wyłączanie soft-delete ==="
az backup vault backup-properties set \
  --resource-group $RG --name $VAULT \
  --soft-delete-feature-state Disable

echo "=== Krok 3: Czyszczenie soft-deleted itemów ==="
sleep 10  # daj Azure chwilę

echo "=== Krok 4: tofu destroy ==="
tofu destroy -auto-approve

echo "=== GOTOWE ==="
