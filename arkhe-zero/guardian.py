import json, hashlib, pathlib
# Guardian 51/49: sin aprobacion humana, no hay ejecucion
def proponer(decision: str):
    h = hashlib.sha256(decision.encode()).hexdigest()
    pathlib.Path("propuesta.json").write_text(json.dumps({"decision": decision, "hash": h, "humano_aprueba": False, "ia_propone": True}, indent=2))
    print(f"Propuesta IA 49%: {h}")
    return h
def aprobar(h: str):
    d = json.loads(pathlib.Path("propuesta.json").read_text())
    assert d["hash"] == h, "limon: hash no coincide"
    d["humano_aprueba"] = True
    d["sello"] = hashlib.sha256((h + "51-HUMANO-APRUEBA").encode()).hexdigest()
    pathlib.Path("propuesta.json").write_text(json.dumps(d, indent=2))
    print(f"✅ Humano 51% aprueba, sello: {d['sello']}")
    print("Sin este sello, no se ejecuta. No banks, no externos.")
if __name__ == "__main__":
    h = proponer("Ejemplo: ejecutar propuesta KRONOS-PROP-001")
    print("Ahora humano debe llamar aprobar(h) en Termux")
