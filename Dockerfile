FROM python:3.13-slim # Comprendre un petit linux pour servir de servir de système d'exploitation. on aurait pu faire from ubuntu puis installer de python complète (plus de contrôle).

# L'espace de travail à l'intérieur du conteneur
WORKDIR /app

COPY pyproject.toml .

# Installer les dépendances
RUN pip install --no-cache-dir .

# Copier le code à exécuter
COPY main.py .

# Exécuter le code
CMD ["python", "main.py"]
