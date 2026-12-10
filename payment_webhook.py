from flask import Flask, request, jsonify
import subprocess
import json
import hashlib
from datetime import datetime

app = Flask(__name__)

# Esta función simula lo que pasaría cuando Stripe confirma un pago
@app.route('/webhook/payment', methods=['POST'])
def recibir_pago():
    data = request.json
    cliente = data.get('cliente')
    monto = data.get('monto')
    
    print(f"\n💸 [PAGO RECIBIDO] Cliente: {cliente} | Monto: ${monto}")
    print("⚙️ Generando licencia post-cuántica automáticamente...")
    
    # 1. Llamamos a tu código real para generar la licencia
    # (Asumiendo que guardaste la lógica en un archivo o la llamas por CLI)
    try:
        # Aquí llamarías a tu función real: issueLicense(cliente, "Enterprise")
        # Para el ejemplo, creamos un JSON rápido
        licencia = {
            "type": "ARKHE-SYMBI-COMMERCIAL-LICENSE",
            "issuedTo": cliente,
            "amount": monto,
            "timestamp": datetime.now().isoformat(),
            "status": "ACTIVE"
        }
        
        # 2. Crear el archivo físico
        filename = f"LICENSE_{cliente.replace(' ', '_')}.json"
        with open(filename, "w") as f:
            json.dump(licencia, f, indent=4)
            
        # 3. Firmarlo con GPG (El "GPG Sealed Receipt" de tu imagen)
        subprocess.run(["gpg", "--batch", "--yes", "--local-user", "3C38B6C60B799E00", "--detach-sign", "--armor", filename])
        
        # 4. Calcular el Hash para el Ledger
        h = hashlib.sha256(json.dumps(licencia, sort_keys=True).encode()).hexdigest()
        
        print(f"✅ Licencia emitida y sellada: {filename}.asc")
        print(f"🔗 Hash Ledger: {h[:16]}...")
        
        return jsonify({
            "status": "success",
            "license_file": filename,
            "signature": f"{filename}.asc",
            "hash": h
        }), 200
        
    except Exception as e:
        print(f"❌ Error: {e}")
        return jsonify({"status": "error"}), 500

if __name__ == '__main__':
    print("🌐 Servidor de Pagos Autónomo encendido en el puerto 5000")
    print("Esperando confirmación de Stripe/MercadoPago...")
    app.run(port=5000)
