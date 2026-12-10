import json, oqs
from pathlib import Path

print("🔍 VERIFICANDO PAQUETE DE GOBERNANZA...")

# Cargar datos
payload = Path("governance_packet.json").read_bytes()
signature = Path("governance_packet.sig").read_bytes()
pub_key = Path("keys_dsa.pub").read_bytes()

# Verificar con ML-DSA-65
verifier = oqs.Signature("ML-DSA-65")
is_valid = verifier.verify(payload, signature, pub_key)

if is_valid:
    print("✅ VERIFICATION RESULT: SUCCESS")
    print("   La firma post-cuántica es válida.")
else:
    print("❌ VERIFICATION FAILED: La firma fue alterada.")

# Verificar GPG
import subprocess
gpg_res = subprocess.run(["gpg", "--verify", "governance_packet.json.asc", "governance_packet.json"], capture_output=True, text=True)
if "Good signature" in gpg_res.stderr:
    print("✅ GPG SIGNATURE: VALID")

# Verificar OTS (puede decir pending, es normal)
print("⏳ OTS STATUS: Verifica en 1-6 horas con 'ots verify governance_packet.json.ots'")
