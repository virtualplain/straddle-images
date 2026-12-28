# For web projects: Node.js, Python with uv, PostgreSQL, Valkey, and Chromium for Playwright.
FROM node:26-trixie-slim@sha256:a74d637856659a6f5bb7e8e815a0c9c0be1901711ae0d0279c1e8a53e8d0c27e AS node
RUN rm /usr/local/bin/docker-entrypoint.sh
FROM ghcr.io/astral-sh/uv:0.14.0@sha256:63f073253f2826c7776cfd6072c08003422c4ada0ed87c7edc734ad2358f2c7f AS uv

FROM straddle-base
# Debian must not make a database here: the user of a microVM cannot start it. Use start-postgres.
RUN mkdir -p /etc/postgresql-common \
	&& echo 'create_main_cluster = false' >/etc/postgresql-common/createcluster.conf \
	&& apt-get update -qq \
	&& DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends \
		libpq-dev postgresql postgresql-contrib valkey-server \
	&& rm -rf /var/lib/apt/lists/* \
	&& ln -s /usr/bin/valkey-cli /usr/local/bin/redis-cli \
	&& ln -s /usr/bin/valkey-server /usr/local/bin/redis-server

COPY --from=node /usr/local/ /usr/local/
COPY --from=uv /uv /uvx /usr/local/bin/
COPY start-postgres /usr/local/bin/

# The user of a microVM has the UID 1000. Playwright writes here when a project needs another version of Chromium.
ENV PLAYWRIGHT_BROWSERS_PATH=/opt/playwright
# renovate: datasource=npm depName=pnpm
ARG PNPM_VERSION=12.31.0
# renovate: datasource=npm depName=playwright
ARG PLAYWRIGHT_VERSION=1.66.1
RUN npm install --global "pnpm@$PNPM_VERSION" "playwright@$PLAYWRIGHT_VERSION" \
	&& playwright install --with-deps chromium \
	&& chown -R 1000:1000 /opt/playwright \
	&& npm cache clean --force && rm -rf /root/.npm /var/lib/apt/lists/*
