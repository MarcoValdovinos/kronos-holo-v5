#!/bin/bash
set -e
mkdir -p orquestacion_logs
cd ~/kronos-holo-v5

echo "=== 1/4 Auditor Contratos ==="
muse exec "Eres Auditor Contratos de KRONOS-HOLO-V5. Solo lectura y reporte, no modifiques archivos. Revisa contracts/ con forge build. Busca bugs, timelock 48h, gobernanza 51/49, oracle CETES. Si no puedes verificar algo, escribe LIMON. Guarda hallazgos con archivo, linea, severidad." > orquestacion_logs/01_contratos.txt 2>&1

echo "=== 2/4 Auditor Repo ==="
muse exec "Eres Auditor Repo de KRONOS-HOLO-V5. Solo reporte, no modifiques. Revisa headers legales, LICENSE, README, PRUEBA_FINAL_*.json, y archivos sin header. Marca TEST lo que sea placeholder, como LICENSE_TechCorp_Mexico.json. Si no es verificable, LIMON." > orquestacion_logs/02_repo.txt 2>&1

echo "=== 3/4 Verificador Sepolia ==="
muse exec "Eres Verificador Sepolia. SOLO LECTURA con cast. No ejecutes, no propongas tx, no uses private keys. Verifica con calls de 1 argumento: propuestoEn, votos, ejecutar view-only. Reporta direcciones, valores y si algo es simulacion o real." > orquestacion_logs/03_sepolia.txt 2>&1

echo "=== 4/4 Pulidor UI ==="
muse exec "Eres Pulidor UI de KRONOS-HOLO-V5. Revisa verificador.html y ventas. No presentes simulacion como real. Reporta links rotos, self-reference, y errores de carga en GitHub Pages. No modifiques sin diff propuesto." > orquestacion_logs/04_ui.txt 2>&1

echo "=== LISTO ==="
ls -lh orquestacion_logs/
