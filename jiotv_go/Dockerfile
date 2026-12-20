ARG BUILD_FROM=alpine:3.21
FROM ${BUILD_FROM}

ARG BUILD_ARCH
ARG TARGETARCH
ARG JIOTV_GO_VERSION=v3.22.0

RUN apk add --no-cache ca-certificates curl jq tzdata tini && \
    ARCH_IN="${BUILD_ARCH:-${TARGETARCH:-amd64}}" && \
    case "${ARCH_IN}" in \
      amd64)          GO_ARCH="amd64" ;; \
      aarch64|arm64)  GO_ARCH="arm64" ;; \
      armv7|arm)      GO_ARCH="arm" ;; \
      i386|386)       GO_ARCH="386" ;; \
      *)              echo "Unsupported architecture: ${ARCH_IN}" >&2; exit 1 ;; \
    esac && \
    curl -fsSL "https://github.com/jiotv-go/jiotv_go/releases/download/${JIOTV_GO_VERSION}/jiotv_go-linux-${GO_ARCH}" -o /usr/local/bin/jiotv_go && \
    chmod +x /usr/local/bin/jiotv_go

COPY rootfs/ /
RUN chmod +x /usr/local/bin/ha-entrypoint.sh

WORKDIR /data/jiotv_go
EXPOSE 5001

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/ha-entrypoint.sh"]
