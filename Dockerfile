# BoxHarbor Prowlarr Image - Multi-Architecture avec support RISC-V
FROM ghcr.io/boxharbor/baseimage-alpine:latest

# Build arguments
ARG BUILD_DATE
ARG VERSION
ARG VCS_REF
ARG PROWLARR_VERSION=2.3.0.5236
ARG TARGETPLATFORM
ARG BUILDPLATFORM

# Labels
LABEL org.opencontainers.image.created="${BUILD_DATE}" \
  org.opencontainers.image.title="BoxHarbor Prowlarr" \
  org.opencontainers.image.description="Lightweight, rootless-compatible Prowlarr image" \
  org.opencontainers.image.url="https://github.com/BoxHarbor/prowlarr" \
  org.opencontainers.image.source="https://github.com/BoxHarbor/prowlarr" \
  org.opencontainers.image.version="${VERSION}" \
  org.opencontainers.image.revision="${VCS_REF}" \
  org.opencontainers.image.vendor="BoxHarbor" \
  org.opencontainers.image.licenses="GPL-3.0" \
  maintainer="BoxHarbor Team"

# Install runtime dependencies
RUN apk add --no-cache \
  bash \
  curl \
  sqlite \
  wget \
  tar \
  file \
  libstdc++ \
  libgcc \
  icu-libs \
  && rm -rf /var/cache/apk/* /tmp/*

# Copy installation script
COPY scripts/install-prowlarr.sh /tmp/install-prowlarr.sh
RUN chmod +x /tmp/install-prowlarr.sh

# Install Prowlarr using the script
RUN PROWLARR_VERSION="${PROWLARR_VERSION}" \
  TARGETPLATFORM="${TARGETPLATFORM}" \
  /tmp/install-prowlarr.sh && \
  rm -f /tmp/install-prowlarr.sh

# Copy default configurations
COPY rootfs/ /

# Expose non-privileged HTTP port
EXPOSE 9696

# Health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
  CMD curl --fail http://localhost:9696/

# Use base image init
CMD []