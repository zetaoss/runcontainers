FROM debian:13.8-slim

RUN useradd -m -d /home/user01 user01 \
    && apt-get update && apt-get install -y --no-install-recommends \
    time \
    mono-complete \
    && rm -rf /var/lib/apt/lists/*

USER user01
WORKDIR /home/user01/
