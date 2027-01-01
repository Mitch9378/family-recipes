FROM debian:trixie-slim

ARG COOKCLI_VERSION=0.45.0

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates coreutils curl tar; \
    case "$(dpkg --print-architecture)" in \
      amd64) COOK_ARCH=x86_64; COOK_LIBC=gnu ;; \
      arm64) COOK_ARCH=aarch64; COOK_LIBC=musl ;; \
      *) echo "Unsupported container architecture: $(dpkg --print-architecture)" >&2; exit 1 ;; \
    esac; \
    ARCHIVE="cook-${COOKCLI_VERSION}-linux-${COOK_ARCH}-${COOK_LIBC}.tar.gz"; \
    curl --fail --silent --show-error --location \
      "https://github.com/cooklang/cookcli/releases/download/v${COOKCLI_VERSION}/${ARCHIVE}" \
      --output /tmp/cook.tar.gz; \
    curl --fail --silent --show-error --location \
      "https://github.com/cooklang/cookcli/releases/download/v${COOKCLI_VERSION}/${ARCHIVE}.sha256" \
      --output /tmp/cook.tar.gz.sha256; \
    printf '%s  %s\n' "$(cat /tmp/cook.tar.gz.sha256)" /tmp/cook.tar.gz | sha256sum --check; \
    tar -xzf /tmp/cook.tar.gz -C /usr/local/bin cook; \
    chmod 0755 /usr/local/bin/cook; \
    rm -f /tmp/cook.tar.gz /tmp/cook.tar.gz.sha256; \
    rm -rf /var/lib/apt/lists/*

WORKDIR /workspace
