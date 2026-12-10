#!/bin/bash
cd ~/kronos-holo-v5
mkdir -p orquestacion_logs
export GEMINI_CLI_TRUST_WORKSPACE=true
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"
echo "=== V4 ==="
echo "--- 1 muse ---"
if command -v muse >/dev/null 2>&1; then
  muse exec "Eres Auditor Contratos de KRONOS-HOLO-V5. Solo reporte, no modifiques. Revisa contracts/ con forge build. Si no puedes verificar, escribe LIMON." > orquestacion_logs/01_muse.txt 2>&1
else
  echo "LIMON muse no en PATH" > orquestacion_logs/01_muse.txt
fi
echo "--- 2 claude ---"
if command -v claude >/dev/null 2>&1; then
  claude -p "Eres Auditor Solidity de KRONOS-HOLO-V5. Solo reporte, no modifiques. Audita contracts/. Si no puedes verificar, LIMON." > orquestacion_logs/02_claude.txt 2>&1
else
  echo "LIMON claude no instalado" > orquestacion_logs/02_claude.txt
fi
echo "--- 3 gemini ---"
if command -v gemini >/dev/null 2>&1; then
  gemini -p "Eres Auditor Docs de KRONOS-HOLO-V5. Solo reporte. Revisa README y verificador.html. Si algo dice que es real cuando es simulacion, marcalo. Si no puedes verificar, LIMON." --skip-trust > orquestacion_logs/03_gemini.txt 2>&1
else
  echo "LIMON gemini no instalado" > orquestacion_logs/03_gemini.txt
fi
echo "=== FIN V4 ==="
ls -lh orquestacion_logs/
cat orquestacion_logs/01_muse.txt
cat orquestacion_logs/02_claude.txt
cat orquestacion_logs/03_gemini.txt
