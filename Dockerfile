# Lightweight image that exposes the `samsungtv` CLI without installing
# anything on the host. See the "Docker" section in README.md for usage.
FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

WORKDIR /src
COPY pyproject.toml README.md ./
COPY samsungtvws ./samsungtvws
RUN pip install ".[async,encrypted,cli]" \
    && rm -rf /src

RUN useradd --create-home --uid 1000 samsungtv \
    && mkdir -p /data \
    && chown samsungtv:samsungtv /data

WORKDIR /data
USER samsungtv

ENTRYPOINT ["samsungtv"]
CMD ["--help"]
