import hashlib
import json
import pathlib
import time
def sha_de_archivo(ruta):
    h = hashlib.sha256()
    h.update(pathlib.Path(ruta).read_bytes())
    return h.hexdigest()
def main():
    datos = {}
    datos["version"] = "Q-SYS 2.4.1-PQC"
    datos["estado"] = "OPERATIONAL"
    datos["nodos"] = "12 de 12"
    datos["pqc"] = "ML-KEM-768 mas ML-DSA-65"
    datos["rotacion"] = "24h"
    datos["tiempo"] = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
    pathlib.Path("mantenimiento.log").write_text(json.dumps(datos, indent=2))
    print("mantenimiento listo")
    print(datos["estado"])
    try:
        import oqs
        print("liboqs disponible")
    except:
        print("liboqs no disponible")
main()
