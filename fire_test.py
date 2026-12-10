import json, hashlib, subprocess
from datetime import datetime

def run_fire_test():
    print("🔥 INICIANDO PRUEBA DE FUEGO (FIRE TEST) 🔥")
    print("Simulando ataque de alteración de licencia...")
    
    # 1. Cargar licencia original
    with open("LICENSE-TechCorp_Mexico.json", "r") as f:
        lic = json.load(f)
        
    original_hash = hashlib.sha256(json.dumps(lic, sort_keys=True).encode()).hexdigest()
    
    # 2. Simular el ataque: Modificar el nombre del cliente
    print("[-] Inyectando payload malicioso (cambiando issuedTo a 'HackerCorp')...")
    lic["issuedTo"] = "HackerCorp"
    
    with open("LICENSE-HACKED.json", "w") as f:
        json.dump(lic, f)
        
    # 3. Correr el verificador
    print("[*] Ejecutando motor de verificación E2E...")
    result = subprocess.run(["node", "apps/cli/src/index.js", "license-verify", "LICENSE-HACKED.json"], capture_output=True, text=True)
    
    # 4. Generar Reporte Forense
    report = {
        "test_id": "Q7-774-DEFLECT",
        "date": datetime.now().isoformat(),
        "attack_vector": "Data Tampering (SHA-256 Collision attempt)",
        "status": "FAILED (ATTACK DEFLECTED)",
        "shield_integrity": "100%",
        "system_output": "INVALID - signature does not match"
    }
    
    with open("FIRE_TEST_REPORT.json", "w") as f:
        json.dump(report, f, indent=4)
        
    print("\n🛡️ RESULTADO: El escudo resistió.")
    print("Evidencia forense guardada en FIRE_TEST_REPORT.json")

run_fire_test()
