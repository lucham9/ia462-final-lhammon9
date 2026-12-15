
FROM python@sha256:7b597db30a536e6b47356692e0f693f55560653c21f04c610611ed80e02911b2 AS builder

WORKDIR /build

COPY requirements.lock .

RUN python -m venv /opt/venv && \
    /opt/venv/bin/pip install --no-cache-dir \
    --require-hashes -r requirements.lock

FROM python@sha256:7b597db30a536e6b47356692e0f693f55560653c21f04c610611ed80e02911b2 AS runtime

# Patch vulnerable Alpine packages
RUN apk add --no-cache --upgrade \
    'busybox>=1.37.0-r32' \
    'busybox-binsh>=1.37.0-r32' \
    'ssl_client>=1.37.0-r32'

RUN addgroup -S appgroup && \
    adduser -S -D -H -G appgroup \
    -h /app -s /bin/false appuser

COPY --from=builder /opt/venv /opt/venv

# Remove unnecessary packaging tools
RUN /opt/venv/bin/python -m pip uninstall -y pip && \
    /usr/local/bin/python -m pip uninstall -y pip

ENV PATH="/opt/venv/bin:$PATH" \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

COPY --chown=appuser:appgroup app/ /app/

USER appuser

EXPOSE 5000

HEALTHCHECK --interval=30s --timeout=5s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:5000/health')"

CMD ["python", "app.py"]
