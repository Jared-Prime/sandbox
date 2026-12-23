# syntax=docker/dockerfile:1

FROM alpine:3.23

ARG PI_VERSION=1.10.0
ARG PNPM_VERSION=12.29.0

ENV SHELL=/usr/bin/bash
ENV PNPM_HOME=/opt/pnpm
ENV UV_PYTHON_INSTALL_DIR=/opt/uv/python
ENV PATH="${UV_PYTHON_INSTALL_DIR}/bin:${PNPM_HOME}/bin:${PATH}"
ENV HOME=/home/agent
ENV UV_PYTHON=3.15
ENV PI_CODING_AGENT_DIR="${HOME}/.config"

RUN addgroup -g 1000 sandbox  && \
    adduser -D -u 1000 -G sandbox -h /home/agent -s /usr/bin/bash agent && \
    mkdir -p "${PI_CODING_AGENT_DIR}"

COPY --from=ghcr.io/astral-sh/uv:alpine3.23 /usr/local/bin/uv /usr/local/bin/uvx /usr/local/bin/

# development packages
RUN apk add --no-cache bash fd ripgrep curl nodejs npm ca-certificates git && \
    uv python install 3.15 && \
    ln -sf /opt/uv/python/*/bin/python3.15 /usr/local/bin/python && \
    ln -sf /opt/uv/python/*/bin/python3.15 /usr/local/bin/python3

RUN npm install -g "pnpm@${PNPM_VERSION}" && \
    pnpm add -g "@earendil-works/pi-coding-agent@${PI_VERSION}" && \
    chown -R 1000:1000 /home/agent

# typesetting packages
RUN apk add --no-cache font-ibm-plex-nerd pango

COPY opt/icc opt/icc

USER 1000:1000

WORKDIR /home/agent

COPY .config /home/agent/.config

CMD ["pi"]
