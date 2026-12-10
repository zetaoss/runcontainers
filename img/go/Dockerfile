FROM golang:1.27

RUN useradd -m -d /home/user01 user01 \
    && apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

USER user01
WORKDIR /go/src/m

# The modules a runbox program can use (go.mod, updated by Dependabot), downloaded into the module cache.
COPY --chown=user01:user01 go.mod go.sum ./
RUN go mod download all
