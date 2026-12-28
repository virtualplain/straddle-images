# Python with uv, and the libraries that common Python packages need to compile.
FROM python:3.14-slim-trixie@sha256:6d1ef73b35eb9aa9e2e268517bc82e2e8ec7a74dbac397b46c70b020331084d0 AS python
FROM ghcr.io/astral-sh/uv:0.14.0@sha256:63f073253f2826c7776cfd6072c08003422c4ada0ed87c7edc734ad2358f2c7f AS uv

FROM straddle-base
RUN apt-get update -qq \
	&& DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends \
		gfortran libbz2-dev libffi-dev libgdbm-dev libjpeg-dev liblzma-dev libncurses-dev libopenblas-dev libpq-dev \
		libreadline-dev libxml2-dev libxslt1-dev libyaml-dev libzstd-dev tk uuid-dev \
	&& rm -rf /var/lib/apt/lists/*

# This Python is first in PATH. The Python of Debian stays in /usr/bin for the programs of Debian.
COPY --from=python /usr/local/ /usr/local/
COPY --from=uv /uv /uvx /usr/local/bin/
RUN ldconfig
