import hashlib
import json
import pathlib
import time
def propuesta_ia(texto):
    h = hashlib.sha256(texto.encode()).hexdigest()
    return h
def aprobar(h, humano):
    if humano == "SI":
        datos = {}
        datos["hash"] = h
        datos["decision"] = "51 por ciento humano aprueba"
        datos["ia"] = "49 por ciento propone"
        datos["tiempo"] = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
        pathlib.Path("propuesta_aprobada.json").write_text(json.dumps(datos, indent=2))
        print("aprobada")
    else:
        print("no aprobada")
h = propuesta_ia("mantener sistema y rotar llaves cada 24h")
aprobar(h, "SI")
