# Base Image
FROM python:3.9-slim

# Working Directory
WORKDIR /app

# Basic Tools (Nano, Git, Wget) install karein
RUN apt-get update && apt-get install -y wget nano git curl unzip

# Files Copy karein
COPY . .

# Dependencies Install karein
RUN pip install --no-cache-dir -r requirements.txt
RUN pip install playwright && playwright install --with-deps chromium

# --- GOTTY (WEB TERMINAL) SETUP ---
# Ye tool download aur install karega
RUN wget https://github.com/yudai/gotty/releases/download/v1.0.1/gotty_linux_amd64.tar.gz \
    && tar -xvf gotty_linux_amd64.tar.gz \
    && mv gotty /usr/local/bin/ \
    && chmod +x /usr/local/bin/gotty \
    && rm gotty_linux_amd64.tar.gz

# Port
ENV PORT=8080

# Start Command (Ye Terminal start karega, Python nahi)
CMD gotty --port $PORT --permit-write --reconnect /bin/bash

