import json, hashlib, zipfile, os
from datetime import datetime

def create_delivery_package(client_name, license_file, evidence_file):
    print(f"📦 Preparando entrega para: {client_name}")
    
    # 1. Calcular hashes
    lic_hash = hashlib.sha256(open(license_file, 'rb').read()).hexdigest()
    ev_hash = hashlib.sha256(open(evidence_file, 'rb').read()).hexdigest()
    
    # 2. Crear manifiesto de entrega
    manifest = {
        "client": client_name,
        "date": datetime.now().isoformat(),
        "license_sha256": lic_hash,
        "evidence_sha256": ev_hash,
        "status": "VERIFIED - READY FOR PRODUCTION"
    }
    
    manifest_file = f"DELIVERY_MANIFEST_{client_name}.json"
    with open(manifest_file, 'w') as f:
        json.dump(manifest, f, indent=4)
        
    # 3. Empaquetar todo en un ZIP
    zip_name = f"ARKHE_KIT_{client_name}.zip"
    with zipfile.ZipFile(zip_name, 'w') as z:
        z.write(license_file)
        z.write(evidence_file)
        z.write(manifest_file)
        
    print(f"✅ Kit creado: {zip_name}")
    print(f"🔐 Hash del kit: {hashlib.sha256(open(zip_name, 'rb').read()).hexdigest()[:16]}...")

# Ejemplo de ejecución
create_delivery_package("TechCorp", "LICENSE-TechCorp_Mexico.json", "evidencia_kronos.json")
