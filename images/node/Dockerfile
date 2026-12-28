# Node.js with npm and pnpm. The file "variants" has the versions.
ARG VARIANT=26
FROM node:26-trixie-slim@sha256:a74d637856659a6f5bb7e8e815a0c9c0be1901711ae0d0279c1e8a53e8d0c27e AS node-26
FROM node:24-trixie-slim@sha256:fc3d17e5f2086c620cceb5410af6a7b1e44e6e3079865fbd991101784c896fe6 AS node-24
FROM node-${VARIANT} AS node
RUN rm /usr/local/bin/docker-entrypoint.sh

FROM straddle-base
COPY --from=node /usr/local/ /usr/local/

# renovate: datasource=npm depName=pnpm
ARG PNPM_VERSION=12.31.0
RUN npm install --global "pnpm@$PNPM_VERSION" && npm cache clean --force && rm -rf /root/.npm
