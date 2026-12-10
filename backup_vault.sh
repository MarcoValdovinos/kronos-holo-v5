#!/bin/bash
echo "🛡️ INICIANDO PROTOCOLO FÉNIX DORADO (Recovery Plan)"
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="$HOME/arkhe-backups"
mkdir -p "$BACKUP_DIR"

echo "[1/3] Empaquetando bóveda de llaves..."
tar -czf "$BACKUP_DIR/vault_$DATE.tar.gz" -C "$HOME" .arkhe-symbi

echo "[2/3] Encriptando con GPG (solo tú puedes abrirlo)..."
gpg -c --batch --passphrase "CAMBIA_ESTA_CLAVE_MAESTRA" "$BACKUP_DIR/vault_$DATE.tar.gz"
rm "$BACKUP_DIR/vault_$DATE.tar.gz"

echo "[3/3] Generando hash de integridad..."
sha256sum "$BACKUP_DIR/vault_$DATE.tar.gz.gpg" > "$BACKUP_DIR/vault_$DATE.sha256"

echo "✅ Respaldo completado: vault_$DATE.tar.gz.gpg"
echo "⚠️  MUEVE ESTE ARCHIVO A UN LUGAR SEGURO (USB o Google Drive privado)."
