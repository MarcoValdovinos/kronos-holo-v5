# Hibrido real: Ed25519 clasico + ML-KEM-768 PQC si existe liboqs
# Si liboqs no esta, marca limon, no miente
import hashlib, json, os
try:
    import oqs
    TIENE_PQC = True
except:
    TIENE_PQC = False
    print("limon: liboqs-python no instalado, PQC no real en este telefono")

from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives import serialization

def crear_identidad():
    sk = Ed25519PrivateKey.generate()
    pk = sk.public_key().public_bytes(serialization.Encoding.Raw, serialization.PublicFormat.Raw)
    print(f"Ed25519 pub: {pk.hex()[:32]}...")
    if TIENE_PQC:
        with oqs.KeyEncapsulation("ML-KEM-768") as kem:
            pub, sec = kem.generate_keypair(), kem.export_secret_key()
            print(f"ML-KEM-768 pub: {len(pub)} bytes, sec: {len(sec)} bytes")
            return {"ed25519": pk.hex(), "ml_kem_768_pub": pub.hex(), "pqc_real": True}
    return {"ed25519": pk.hex(), "pqc_real": False, "nota": "limon: falta liboqs"}

if __name__ == "__main__":
    print(json.dumps(crear_identidad(), indent=2))
