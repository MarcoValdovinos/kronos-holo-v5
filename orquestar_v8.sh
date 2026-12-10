#!/bin/bash
cd ~/kronos-holo-v5
mkdir -p orquestacion_logs
echo "=== V8 orden correcto ==="
echo "--- 1 muse ---"
muse exec --preset empty --trust-workspace --disable-sandbox "Eres Auditor Contratos de KRONOS-HOLO-V5. Solo reporte, no modifiques. Revisa contracts/ con forge build. Si no puedes verificar, escribe LIMON." > orquestacion_logs/01_muse.txt 2>&1
echo "--- 2 forge ---"
forge build > orquestacion_logs/03_forge.txt 2>&1
echo "--- 3 gemini ---"
echo "LIMON gemini cuota free tier 20/dia agotada, retry 23h45m." > orquestacion_logs/02_gemini.txt
echo "--- 4 claude ---"
echo "LIMON claude no disponible para linux-arm64-android." > orquestacion_logs/04_claude.txt
echo "=== FIN V8 ==="
ls -lh orquestacion_logs/
cat orquestacion_logs/01_muse.txt
cat orquestacion_logs/03_forge.txt
