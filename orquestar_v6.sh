#!/bin/bash
cd ~/kronos-holo-v5
mkdir -p orquestacion_logs
export GEMINI_CLI_TRUST_WORKSPACE=true
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"
echo "=== V6 ==="
echo "--- 1 muse ---"
muse exec "Eres Auditor Contratos de KRONOS-HOLO-V5. Solo reporte, no modifiques. Revisa contracts/ con forge build. Si no puedes verificar, escribe LIMON." > orquestacion_logs/01_muse.txt 2>&1
echo "--- 2 gemini ---"
gemini -p "Eres Auditor Docs de KRONOS-HOLO-V5. Solo reporte. Revisa README y verificador.html. Si algo dice que es real cuando es simulacion o TEST, marcalo. La licencia TechCorp Mexico es TEST, no cliente real. Si no puedes verificar, LIMON." --skip-trust > orquestacion_logs/02_gemini.txt 2>&1
echo "--- 3 forge ---"
forge build > orquestacion_logs/03_forge.txt 2>&1
echo "--- 4 claude ---"
echo "LIMON claude native binary no disponible para linux-arm64-android." > orquestacion_logs/04_claude.txt
echo "=== FIN V6 ==="
ls -lh orquestacion_logs/
cat orquestacion_logs/01_muse.txt
cat orquestacion_logs/02_gemini.txt
cat orquestacion_logs/03_forge.txt
