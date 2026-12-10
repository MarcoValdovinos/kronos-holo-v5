#!/bin/bash
cd ~/kronos-holo-v5
TANDA=$(gum choose "Tanda 1 Contratos" "Tanda 2 Repo y Docs" "Tanda 3 Tests" "Tanda 4 Sepolia" "Todo")
echo "Elegiste: $TANDA"
if gum confirm "¿Corro $TANDA? Mainnet sigue bloqueado, solo reporte."; then
  gum spin --spinner dot --title "Corriendo $TANDA..." -- ./orquestar_todos.sh
else
  echo "No se corrió nada."
fi
