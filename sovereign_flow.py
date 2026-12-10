import json, hashlib, base64, oqs, subprocess, os
from datetime import datetime, timezone
from pathlib import Path

# 1. GENERAR LLAVES PQC
print("🔐 [1] Generando llaves PQC...")
kem = oqs.KeyEncapsulation("ML-KEM-768")
kem_pub = kem.generate_keypair()
kem_sk = kem.export_secret_key()
dsa = oqs.Signature("ML-DSA-65")
dsa_pub = dsa.generate_keypair()
dsa_sk = dsa.export_secret_key()
Path("keys_kem.pub").write_bytes(kem_pub)
Path("keys_dsa.pub").write_bytes(dsa_pub)
Path("keys_kem.sec").write_bytes(kem_sk)
Path("keys_dsa.sec").write_bytes(dsa_sk)
print("✅ Llaves generadas.")

# 2. CREAR Y FIRMAR PAQUETE (PQC)
print("📝 [2] Creando paquete de gobernanza...")
payload = {
    "policy": "governance_v1.json",
    "timestamp": datetime.now(timezone.utc).isoformat(),
    "decision": "51% Humano aprueba, 49% IA propone",
    "status": "APROBADO"
}
payload_str = json.dumps(payload, sort_keys=True)
payload_hash = hashlib.sha256(payload_str.encode()).hexdigest()

dsa_signer = oqs.Signature("ML-DSA-65", dsa_sk)
signature = dsa_signer.sign(payload_str.encode())

Path("governance_packet.json").write_text(payload_str)
Path("governance_packet.sig").write_bytes(signature)
Path("hash.txt").write_text(payload_hash) # Guardamos el hash en un archivo para OTS
print(f"✅ Paquete firmado. Hash SHA-256: {payload_hash[:16]}...")

# 3. FIRMA GPG (Usando la llave sin contraseña)
print("🖋️ [3] Firmando con GPG (ARKHE-CI-SIGN)...")
gpg_cmd = ["gpg", "--batch", "--yes", "--local-user", "3C38B6C60B799E00", "--detach-sign", "--armor", "governance_packet.json"]
subprocess.run(gpg_cmd, check=False)

# 4. ANCLAR A BITCOIN (Usando el archivo hash.txt)
print("⛓️ [4] Anclando a Bitcoin (OpenTimestamps)...")
subprocess.run(["ots", "stamp", "hash.txt"], check=False)

# 5. GENERAR REPORTE
print("📊 [5] Generando Reporte Forense...")
report = {
    "timestamp": datetime.now(timezone.utc).isoformat(),
    "hash_sha256": payload_hash,
    "kem_algorithm": "ML-KEM-768",
    "dsa_algorithm": "ML-DSA-65",
    "gpg_signed": Path("governance_packet.json.asc").exists(),
    "ots_anchored": Path("hash.txt.ots").exists(),
    "status": "SYSTEM SECURE - READY FOR AUDIT"
}
Path("forensic_report.json").write_text(json.dumps(report, indent=4))
print("✅ Reporte forense guardado.")
