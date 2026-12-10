#!/bin/bash
cd ~/kronos-holo-v5
mkdir -p orquestacion_logs
echo "=== V3 solo agentes instalados ==="
echo "--- 1 muse ---"
muse exec "Eres Auditor Contratos KRONOS-HOLO-V5. Solo reporte, no modifiques. Revisa contracts/ con forge build. Si no puedes verificar, escribe LIMON." > orquestacion_logs/01_muse.txt 2>&1
echo "--- 2 Claude ---"
claude -p "Eres Auditor Solidity KRONOS-HOLO-V5. Solo reporte, no modifiques. Audita contracts/. Busca reentrancy, access control, timelock. Si no puedes verificar, LIMON." > orquestacion_logs/02_claude.txt 2>&1
echo "--- 3 Gemini ---"
gemini -p "Eres Auditor Docs KRONOS-HOLO-V5. Solo reporte. Revisa README y verificador.html. Si algo dice que es real cuando es simulacion, marcalo. Si no puedes verificar, LIMON." > orquestacion_logs/03_gemini.txt 2>&1
echo "=== FIN V3 ==="
ls -lh orquestacion_logs/
cat orquestacion_logs/01_muse.txt
cat orquestacion_logs/02_claude.txt
cat orquestacion_logs/03_gemini.txt
