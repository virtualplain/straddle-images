# The image that the other images start from: Debian 13 with a C and C++ toolchain, Python 3 and common command
# line tools. The user of a microVM is not root and cannot install Debian packages, so the packages must be here.
FROM debian:13@sha256:db311a288aef4e4e0a3c2c1de9a948150774c7a16ac449fc117c899faff8902c

SHELL ["/bin/bash", "-euo", "pipefail", "-c"]

# The upgrade gets the security patches that are newer than the Debian image.
# There is no sudo: a microVM gives no program more rights.
RUN export DEBIAN_FRONTEND=noninteractive \
	&& apt-get update -qq \
	&& apt-get upgrade -y -qq \
	&& apt-get install -y -qq --no-install-recommends \
		build-essential ca-certificates cmake cpio curl diffutils fd-find file gdb git jq less \
		libffi-dev libsqlite3-dev libssl-dev man-db nano ninja-build openssh-client patch \
		pkg-config procps python3 python3-dev python3-pip python3-venv ripgrep shellcheck sqlite3 strace tmux \
		tree unzip vim-tiny wget xz-utils zip zlib1g-dev \
	&& rm -rf /var/lib/apt/lists/* \
	&& ln -s /usr/bin/fdfind /usr/local/bin/fd

COPY profile.sh /etc/profile.d/dev.sh

ENV LANG=C.UTF-8

CMD ["bash", "-l"]
