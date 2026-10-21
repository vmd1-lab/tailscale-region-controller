FROM python:3.11-slim@sha256:e88e9763f943ec1834f992a4b51e0f24500486803e8bc534e5767af9ea65f6ce
LABEL org.opencontainers.image.source="https://github.com/vmd1/homelab" \
      org.opencontainers.image.description="Tailscale region watcher"
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1 PIP_NO_CACHE_DIR=1 PIP_DISABLE_PIP_VERSION_CHECK=1
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY watcher.py .
USER 65532:65532
CMD ["python", "/app/watcher.py"]
