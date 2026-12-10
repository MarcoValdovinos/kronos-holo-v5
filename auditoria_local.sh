#!/bin/bash
cd ~/kronos-holo-v5
mkdir -p orquestacion_logs
echo "=== AUDITORIA LOCAL SIN AGENTES EXTERNOS ===" > orquestacion_logs/auditoria_local.txt
echo "--- forge build ---" >> orquestacion_logs/auditoria_local.txt
forge build >> orquestacion_logs/auditoria_local.txt 2>&1
echo "--- git status ---" >> orquestacion_logs/auditoria_local.txt
git status --short >> orquestacion_logs/auditoria_local.txt 2>&1
echo "--- archivos que NUNCA se suben ---" >> orquestacion_logs/auditoria_local.txt
ls -la *.sec *.log wallet*.json 2>&1 | head -n 20 >> orquestacion_logs/auditoria_local.txt
echo "=== FIN ===" >> orquestacion_logs/auditoria_local.txt
cat orquestacion_logs/auditoria_local.txt
