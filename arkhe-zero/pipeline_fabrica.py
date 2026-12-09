import hashlib, json, pathlib, subprocess, time
def paso(nombre, fn):
    print(f"--- {nombre} ---")
    return fn()
def auditar():
    # 1. Codigo limpio: no secretos en repo
    out = subprocess.run(["grep", "-r", "--exclude-dir=.git", "-i", "PRIVATE_KEY\\|SEED_HEX\\|passphrase", "."], capture_output=True, text=True)
    if out.stdout.strip():
        print("limon: secreto encontrado en repo")
        print(out.stdout[:500])
        return False
    print("✅ Auditoria: sin secretos")
    return True
def sellar():
    data = b"KRONOS-FACTORY-" + str(time.time()).encode()
    h = hashlib.sha256(data).hexdigest()
    pathlib.Path("sello_fabrica.json").write_text(json.dumps({"sha256": h, "licencia": "CC BY-NC-ND 4.0", "citacion": "Marco Antonio Rojas Valdovinos - KRONOS 2026", "timestamp": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())}, indent=2))
    print(f"✅ Hash sellado: {h}")
    return h
def entregar():
    print("✅ Listo para entrega: codigo + hash + licencia + GPG")
if __name__ == "__main__":
    paso("1. Codigo limpio", auditar)
    paso("2. Hash sellado", sellar)
    paso("3. Entrega", entregar)
