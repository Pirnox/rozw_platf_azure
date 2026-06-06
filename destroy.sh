#!/bin/bash
set +e  # nie wywalaj na pierwszym błędzie, idziemy dalej

RG="rg-projekt-vm-ne"
VAULT="rsv-projekt"
BMT="AzureIaasVM"

echo "=== Krok 1: Wyłączanie protection i kasowanie aktywnych backupów ==="
az backup protection disable \
  --resource-group $RG --vault-name $VAULT \
  --backup-management-type $BMT \
  --container-name vm-nginx-1 --item-name vm-nginx-1 \
  --delete-backup-data true --yes 2>/dev/null && echo "vm-nginx-1: wyłączone"

az backup protection disable \
  --resource-group $RG --vault-name $VAULT \
  --backup-management-type $BMT \
  --container-name vm-windows --item-name vm-windows \
  --delete-backup-data true --yes 2>/dev/null && echo "vm-windows: wyłączone"

echo "=== Krok 2: Sprawdzanie soft-deleted itemów ==="
SOFT_DELETED=$(az backup item list \
  --resource-group $RG --vault-name $VAULT \
  --backup-management-type $BMT \
  --query "[?properties.isScheduledForDeferredDelete].name" -o tsv 2>/dev/null)

if [ -n "$SOFT_DELETED" ]; then
  echo "Znaleziono soft-deleted itemy: $SOFT_DELETED"
  for ITEM in $SOFT_DELETED; do
    echo "Undelete i pełne usunięcie: $ITEM"
    az backup protection undelete \
      --resource-group $RG --vault-name $VAULT \
      --backup-management-type $BMT \
      --container-name $ITEM --item-name $ITEM 2>/dev/null
    
    sleep 5
    
    az backup protection disable \
      --resource-group $RG --vault-name $VAULT \
      --backup-management-type $BMT \
      --container-name $ITEM --item-name $ITEM \
      --delete-backup-data true --yes 2>/dev/null
  done
else
  echo "Brak soft-deleted itemów"
fi

echo "=== Krok 3: Czekam 30s aż Azure ogarnie ==="
sleep 30

echo "=== Krok 4: tofu destroy ==="
tofu destroy -auto-approve

echo "=== GOTOWE ==="
