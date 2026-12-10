#!/bin/bash
cd ~/kronos-holo-v5
mkdir -p orquestacion_todos_logs
echo "=== KRONOS-HOLO-V5 - TODOS LOS AGENTES ==="

# Función que corre un agente si existe, si no marca LIMON y sigue
run_agente() {
  NOMBRE=$1
  COMANDO=$2
  ARCHIVO=$3
  echo "--- $NOMBRE ---"
  if command -v $COMANDO >/dev/null 2>&1; then
    echo "Corriendo $NOMBRE..."
    eval "$4" > "orquestacion_todos_logs/$ARCHIVO" 2>&1 || echo "LIMON: $NOMBRE falló, ver log" >> "orquestacion_todos_logs/$ARCHIVO"
    echo "OK $NOMBRE -> orquestacion_todos_logs/$ARCHIVO"
  else
    echo "LIMON: $NOMBRE no instalado, se salta" > "orquestacion_todos_logs/$ARCHIVO"
    echo "LIMON $NOMBRE no instalado"
  fi
}

# TANDA 1 - Auditores en paralelo, los más pesados
run_agente "muse-Auditor-Contratos" "muse" "01_muse_contratos.txt" 'muse exec "Eres Auditor Contratos KRONOS-HOLO-V5. Solo reporte, no modifiques. Revisa contracts/ con forge build. Busca bugs, timelock 48h, gobernanza 51/49, oracle CETES 850. Si no puedes verificar, escribe LIMON."'

run_agente "Claude-Auditor-Solidity" "claude" "02_claude_solidity.txt" 'claude -p "Eres Auditor Solidity KRONOS-HOLO-V5. Solo reporte, no modifiques. Audita contracts/ linea por linea. Busca reentrancy, access control, oracle manipulation, errores de timelock. Si no puedes verificar, LIMON."'

# TANDA 2 - Repo y Docs
run_agente "OpenCode-Auditor-Repo" "opencode" "03_opencode_repo.txt" 'opencode run "Eres Auditor Repo KRONOS-HOLO-V5. Solo reporte. Revisa headers legales, LICENSE, README, PRUEBA_FINAL_*.json, archivos sin header. Marca TEST lo que sea placeholder como LICENSE_TechCorp_Mexico.json. Si no es verificable, LIMON."'

run_agente "Gemini-Auditor-Docs" "gemini" "04_gemini_docs.txt" 'gemini -p "Eres Auditor Docs KRONOS-HOLO-V5. Solo reporte. Revisa README, manifiesto_kronos_2026.md, verificador.html. ¿La doc dice que algo es real cuando es simulacion? Marca eso. ¿Hay links rotos? Si no puedes verificar, LIMON."'

# TANDA 3 - Tests y Seguridad
run_agente "Codex-Tests" "codex" "05_codex_tests.txt" 'codex exec "Eres Generador Tests KRONOS-HOLO-V5. No modifiques, solo propone tests. Propón tests Foundry para HoloV5, Gobernanza, PuenteBoro, OraculoYield, VCAncla, OmniOmegaAct9, ManifiestoAncla. Cubre timelock, votos 51/49, oracle. Si no puedes verificar, LIMON."'

run_agente "Aider-Pair-Fixer" "aider" "06_aider_fixer.txt" 'aider --message "Eres Pair Fixer KRONOS-HOLO-V5. No apliques cambios, solo propone diffs. Lee orquestacion_todos_logs/01_muse_contratos.txt y 02_claude_solidity.txt y propone los 5 fixes más críticos con diff. Si un fix toca timelock o mainnet, detente y marca LIMON."'

# TANDA 4 - Verificación Sepolia solo lectura
run_agente "muse-Verificador" "muse" "07_goose_sepolia.txt" 'muse run --text "Eres Verificador Sepolia. SOLO LECTURA con cast. No ejecutes, no propongas tx, no uses private keys. Verifica con calls de 1 argumento: propuestoEn, votos, ejecutar view-only. Reporta direcciones y valores. Si es simulacion, dilo."'

# TANDA 5 - Reviewer final
run_agente "Copilot-Reviewer" "copilot" "08_copilot_review.txt" 'copilot -p "Eres Reviewer Final KRONOS-HOLO-V5. Revisa el diff y los logs 01 al 07. ¿Qué es bloqueo? ¿Qué es limón? ¿Qué se puede aplicar sin riesgo? No apliques nada."'

echo ""
echo "=== SINTESIS CON MUSE CODE ==="
muse exec "Eres Orquestador Final KRONOS-HOLO-V5. Lee todos los archivos en orquestacion_todos_logs/01*.txt hasta 08*.txt. Sintetiza en una tabla: archivo, hallazgo, severidad, agente que lo encontró, fix propuesto, necesita aprobación humana si/no. No inventes. Lo no verificable marca LIMON. No apliques fixes. Solo síntesis." > orquestacion_todos_logs/99_sintesis_final.txt 2>&1

echo "=== LISTO ==="
ls -lh orquestacion_todos_logs/
glow orquestacion_todos_logs/99_sintesis_final.txt
