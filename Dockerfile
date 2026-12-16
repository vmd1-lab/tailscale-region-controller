FROM python:3.11-slim@sha256:7032841967d07aa3353905945dc186901c89b6b319c61425f4439f677a4a8a34
LABEL org.opencontainers.image.source="https://github.com/vmd1-lab/tailscale-region-controller" \
      org.opencontainers.image.description="Tailscale region watcher"
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1 PIP_NO_CACHE_DIR=1 PIP_DISABLE_PIP_VERSION_CHECK=1
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY watcher.py .
USER 65532:65532
CMD ["python", "/app/watcher.py"]
