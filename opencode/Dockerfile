# syntax=docker/dockerfile:1

FROM node:26.13-alpine3.24 AS node
# @TODO: smolvm gets a 500 error from dhi.io
# FROM dhi.io/node:26-alpine-dev

ARG OPENCODE_VERSION=2.4.3
ARG PNPM_VERSION=12.21.0
ARG TYPESCRIPT_VERSION=7.0.2

ENV SHELL=/usr/bin/bash
ENV PNPM_HOME=/opt/pnpm
ENV PATH="${PNPM_HOME}/bin:${PATH}"

RUN npm install -g "pnpm@${PNPM_VERSION}"

RUN pnpm add -g "typescript@${TYPESCRIPT_VERSION}"

RUN pnpm add -g "@opencode/cli@${OPENCODE_VERSION}" --allow-build=@opencode/cli

FROM alpine:3.24
# @TODO: smolvm gets a 500 error from dhi.io
# FROM dhi.io/alpine-base:3.24

RUN addgroup -g 1000 sandbox  && \
    adduser -D -u 1000 -G sandbox -h /home/agent -s /usr/bin/bash agent

RUN mkdir -p /home/agent/.config/opencode && \
    chown -R 1000:1000 /home/agent/

RUN apk add --no-cache bash ripgrep git jq curl

COPY --from=node /usr/lib/libstdc++.so* /usr/lib/libgcc_s.so* /usr/lib/
COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=node /usr/local/bin/pnpm /usr/local/bin/pnpm
COPY --from=node /usr/local/lib/node_modules/pnpm  /usr/local/lib/node_modules/pnpm
COPY --from=node --chown=1000:1000 /opt/pnpm /opt/pnpm

COPY agents/doctor.sh /opt/scripts/doctor.sh
COPY agents/doctor/*.sh /opt/scripts/doctor/
COPY agents/*.md /etc/opencode/agents/
COPY anomaly.jsonc /etc/opencode/opencode.jsonc

USER 1000:1000

ENV SHELL=/usr/bin/bash
ENV PNPM_HOME=/opt/pnpm
ENV PATH="${PNPM_HOME}/bin:${PATH}"

COPY skills /home/agent/.config/opencode/skills

CMD [ "opencode" ]
