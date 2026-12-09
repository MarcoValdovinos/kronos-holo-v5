import hashlib, json, pathlib, time
def hash_repo():
    h = hashlib.sha256()
    for p in sorted(pathlib.Path(".").rglob("*")):
        if p.is_file() and ".git" not in str(p) and "cache" not in str(p) and "out" not in str(p) and "wallet" not in str(p) and ".gitignore" not in str(p):
            h.update(p.read_bytes())
    return h.hexdigest()
sello = hash_repo()
final = {"nombre": "FINAL CROWN SEAL", "estado": "CLOSING SOVEREIGN SYSTEM", "sha256_repo": sello, "gobernanza": "51% Humano decide, 49% IA propone", "timestamp": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()), "citacion": "Marco Antonio Rojas Valdovinos - KRONOS 2026", "licencia": "CC BY-NC-ND 4.0"}
pathlib.Path("FINAL_CROWN_SEAL.json").write_text(json.dumps(final, indent=2))
print(f"✅ FINAL_CROWN_SEAL.json sello: {sello}")
