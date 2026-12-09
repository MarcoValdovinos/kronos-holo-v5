import json, hashlib, time, pathlib
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives import serialization

# 1. Paquete de gobernanza
packet = {"policy": "gobernanza_v1.json", "timestamp": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()), "decision": "51% Humano decide, 49% IA propone", "version": "gobernanza_v1.0"}
pathlib.Path("governance_packet.json").write_text(json.dumps(packet, indent=2))
print("✅ governance_packet.json")

# 2. Hash SHA3-512 sello
data = pathlib.Path("governance_packet.json").read_bytes()
sello = hashlib.sha3_512(data).hexdigest()
print(f"SHA3-512: {sello}")

# 3. Firma Ed25519 + intento PQC real
sk = Ed25519PrivateKey.generate()
sig = sk.sign(data)
print(f"Ed25519 sig: {sig.hex()[:64]}...")
try:
    import oqs
    with oqs.Signature("ML-DSA-65") as signer:
        pub = signer.generate_keypair()
        sig_pqc = signer.sign(data)
        print(f"ML-DSA-65 real: pub {len(pub)} bytes, sig {len(sig_pqc)} bytes")
        pqc_real = True
except Exception as e:
    print(f"limon: ML-DSA-65 no disponible: {e}")
    pqc_real = False

# 4. Reporte forense
report = {"timestamp": packet["timestamp"], "version": "gobernanza_v1.0", "sha3_512_seal": sello, "ed25519_sig": sig.hex(), "pqc_real": pqc_real, "status": "VERIFICADO" if pqc_real else "limon: PQC no real, solo Ed25519"}
pathlib.Path("forensic_report.json").write_text(json.dumps(report, indent=2))
print("✅ forensic_report.json")
