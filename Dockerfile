FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PENNYLANE_HOST=0.0.0.0 \
    PENNYLANE_PORT=5033 \
    PENNYLANE_DATA=/data \
    PENNYLANE_CONFIG=/data/config.json \
    PENNYLANE_REMOTE=0

WORKDIR /app

COPY pyproject.toml README.md ./
COPY pennylane ./pennylane
COPY web ./web

RUN pip install --no-cache-dir "flask>=3.0" "curl_cffi>=0.10" "segno>=1.6" "pillow>=10"

EXPOSE 5033

CMD ["python", "-m", "pennylane.server"]
