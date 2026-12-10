# Usar una imagen oficial de Python ligera
FROM python:3.11-slim

# Instalar dependencias del sistema (GPG, OpenTimestamps, liboqs deps)
RUN apt-get update && apt-get install -y \
    gnupg \
    curl \
    build-essential \
    libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Directorio de trabajo
WORKDIR /app

# Copiar los requerimientos e instalarlos
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar todo el código
COPY . .

# Exponer el puerto del webhook
EXPOSE 5000

# Comando de arranque
CMD ["python3", "payment_webhook.py"]
