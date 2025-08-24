FROM python:3.12-slim-bookworm

LABEL maintainer="github.com/peplxx"
LABEL version="0.1.0"

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    gcc \
    g++ \
    make \
    python3-dev \
    curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir uv cython

WORKDIR /build

COPY pyproject.toml .
COPY uv.lock .

RUN uv pip install --system -r pyproject.toml


CMD ["sh", "-c", "echo 'Cython version:' && cython --version && echo 'Python version:' && python --version && echo 'GCC version:' && gcc --version"]