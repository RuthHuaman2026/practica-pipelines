# Usa una imagen base de Python 3.10 según el requerimiento [cite: 52]
FROM python:3.10-slim

# Establece el directorio de trabajo dentro del contenedor
WORKDIR /app

# Copia el archivo de dependencias primero para optimizar la caché de Docker [cite: 81]
COPY requirements.txt .

# Instala las librerías necesarias (pytest y flake8) [cite: 22, 54]
RUN pip install --no-cache-dir -r requirements.txt

# Copia todo el contenido de tu proyecto al contenedor [cite: 16, 77, 79]
COPY . .

# Comando para ejecutar las pruebas al iniciar el contenedor (opcional)
# O simplemente para mantener el contenedor listo para el CRUD
CMD ["python", "crud.py"]