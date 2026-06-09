# Imagem base - Python 3.13 Slim
FROM python:3.13-slim

# Evita prompts interativos
ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set work directory
WORKDIR /app

RUN apt-get update \
    && apt-get install -y \
    --no-install-recommends \
    curl \
    && rm -rf /var/lib/apt/lists/* 

RUN mkdir /app/logs || true && \
    mkdir /app/src || true && \
    mkdir /app/src/static || true && \
    mkdir /app/src/media || true && \
    mkdir /app/src/templates || true && \
    mkdir /app/src/staticfiles || true


# Instala bibliotecas Python para ODBC e MySQL
COPY requirements.txt /app/
RUN pip install --upgrade pip && \
    pip install -r requirements.txt

# Copy project
COPY . /app/

# Copy and configure entrypoint script
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Use entrypoint script
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

# Default command shell
CMD ["/bin/bash"]