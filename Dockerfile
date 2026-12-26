
FROM ubuntu:24.04

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    && rm -rf /var/lib/apt/lists/*

USER ubuntu

RUN curl -fsSL https://chatgpt.com/codex/install.sh | sh

ENTRYPOINT ["/home/ubuntu/.local/bin/codex"]
