FROM golang:1.27

RUN useradd -m -d /home/user01 user01 \
    && apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

USER user01
WORKDIR /go/src/m

# The modules a runbox program can use (go.mod, updated by Renovate), compiled into the build cache with the standard
# library, so a run compiles only runbox.go: in seconds and within bob's process limit (PidsLimit 100).
# tools.go (the imports) is mounted for the build only and is not in the image.
COPY --chown=user01:user01 go.mod go.sum ./
RUN --mount=type=bind,source=tools.go,target=/go/src/m/tools.go \
    go build -tags tools all
