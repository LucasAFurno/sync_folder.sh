#!/bin/bash
# Sincroniza una carpeta local con una remota usando rsync por SSH.
# Uso: ./sync_folder.sh /ruta/local usuario@host:/ruta/remota

if [ $# -ne 2 ]; then
  echo "Uso: $0 /ruta/local usuario@host:/ruta/remota"
  exit 1
fi

ORIGEN="$1"
DESTINO="$2"

# Sincroniza en ambos sentidos (local -> remoto)
rsync -avh --delete "$ORIGEN" "$DESTINO"

# Si querés sincronizar también de remoto a local, descomentá:
# rsync -avh --delete "$DESTINO" "$ORIGEN"
