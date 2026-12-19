FROM ghcr.io/jonohill/bootc-base-image:12

# Set to 0 to build a test variant with no application quadlets enabled.
# Tailscale and the base system services remain enabled either way, which
# lets the networking be tested in isolation.
ARG ENABLE_QUADLETS=1

COPY root/ /

RUN systemctl enable host-firewall.service

RUN bind-quadlet-images

# data volume
RUN systemctl enable var-mnt-data.mount

# Read-only container-log (journal) access for the goose agent over HTTP,
# bound to the goose bridge gateway — see
# /etc/systemd/system/systemd-journal-gatewayd.socket.d/goose-bridge.conf
RUN dnf install -y systemd-journal-remote && dnf clean all && \
    systemctl enable systemd-journal-gatewayd.socket

# Test variant: strip the application quadlets (and their bound-image links)
# so nothing but the base system + tailscale starts. Run last so all layers
# above are shared with the normal image.
RUN if [ "$ENABLE_QUADLETS" != "1" ]; then \
        rm -rf /usr/share/containers/systemd/* /usr/lib/bootc/bound-images.d/* && \
        systemctl disable grafana-proxy.socket; \
    fi

ARG IMAGE_REVISION=unknown
ARG IMAGE_BUILD=dev
LABEL org.opencontainers.image.source="https://github.com/jonohill/larry-image" \
      org.opencontainers.image.revision="$IMAGE_REVISION" \
      nz.jonohill.build="$IMAGE_BUILD"
