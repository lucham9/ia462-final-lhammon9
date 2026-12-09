FROM python@sha256:9aaa474097d094040649f2162a627c0049b408f52138d980916788d80f04802f AS builder

WORKDIR /build

COPY requirements.lock .

RUN python -m venv /opt/venv && \
    /opt/venv/bin/pip install --no-cache-dir \
    --require-hashes -r requirements.lock

FROM python@sha256:9aaa474097d094040649f2162a627c0049b408f52138d980916788d80f04802f AS runtime

RUN groupadd --system appgroup && \
    useradd --system --gid appgroup \
    --home-dir /app --shell /usr/sbin/nologin appuser

COPY --from=builder /opt/venv /opt/venv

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
