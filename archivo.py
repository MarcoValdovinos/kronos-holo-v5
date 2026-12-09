import hashlib
import json
import pathlib
import time
def archivar(nombre, contenido):
    h = hashlib.sha256(contenido.encode()).hexdigest()
    datos = {}
    datos["archivo"] = nombre
    datos["sha256"] = h
    datos["seccion"] = "MD-33 ARCHIVE VAULT"
    datos["estado"] = "IMMUTABLE"
    datos["tiempo"] = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
    pathlib.Path(nombre + ".json").write_text(json.dumps(datos, indent=2))
    print("archivado en oceano")
    print(h)
archivar("evidencia_kronos", "sello final verificado con SIGN-3")
