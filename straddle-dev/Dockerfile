# The image for work on Straddle, and for general software development: Go, Node.js, Rust, Python, a C and C++
# toolchain, and libkrun. It is for Linux on ARM.
#
# Each download has a version and a SHA-256. To update a tool, change both.
FROM debian:13@sha256:db311a288aef4e4e0a3c2c1de9a948150774c7a16ac449fc117c899faff8902c

ARG GO_VERSION=1.27.5
ARG GO_SHA256=6646f0fca41f88090aef3ebbfc2b93a80b33c329f16f8a140302809eea0ebbdb
ARG NODE_VERSION=26.15.1
ARG NODE_SHA256=47740c479c839dec174bfffccda8207540211c4d33031759fa168472f2fa6420
ARG RUST_VERSION=1.100.1
ARG RUST_SHA256=480fe52727ce7372f0b2597c24e462bb3f25d1dc534a05c3e003cf7254e69153
ARG UV_VERSION=0.14.0
ARG UV_SHA256=8c02faed8eca1fba99194a9ee56c4795ff78d894bb28559cc2898257d7a88fef
# The Homebrew build of libkrun for Linux. Use the version that Straddle uses on macOS (scripts/fetch.py there).
ARG KRUN_VERSION=1.19.8
ARG KRUN_SHA256=0f517b8fec8a313ae939366ce4881bf9f4bbcbba4dad77f7ad91aa3ad5340972

SHELL ["/bin/bash", "-euo", "pipefail", "-c"]

# libvirglrenderer1 is for libkrun. There is no sudo: a microVM gives no program more rights.
RUN apt-get update -qq \
	&& DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends \
		build-essential ca-certificates cmake cpio curl diffutils fd-find file gdb git jq less \
		libffi-dev libsqlite3-dev libssl-dev libvirglrenderer1 man-db nano ninja-build openssh-client patch \
		pkg-config procps python3 python3-dev python3-pip python3-venv ripgrep shellcheck sqlite3 strace tmux \
		tree unzip vim-tiny wget xz-utils zip zlib1g-dev \
	&& rm -rf /var/lib/apt/lists/* \
	&& ln -s /usr/bin/fdfind /usr/local/bin/fd

RUN cd /tmp \
	&& get() { curl -fsSL --retry 3 -o "$1" "$2" && echo "$3  $1" | sha256sum -c --quiet; } \
	&& get go.tar.gz "https://go.dev/dl/go$GO_VERSION.linux-arm64.tar.gz" "$GO_SHA256" \
	&& tar -xzf go.tar.gz -C /usr/local \
	&& ln -s /usr/local/go/bin/go /usr/local/go/bin/gofmt /usr/local/bin/ \
	&& get node.tar.xz "https://nodejs.org/dist/v$NODE_VERSION/node-v$NODE_VERSION-linux-arm64.tar.xz" "$NODE_SHA256" \
	&& tar -xJf node.tar.xz -C /usr/local --strip-components=1 --no-same-owner --exclude='*.md' --exclude='*/LICENSE' \
	&& get rust.tar.xz "https://static.rust-lang.org/dist/rust-$RUST_VERSION-aarch64-unknown-linux-gnu.tar.xz" "$RUST_SHA256" \
	&& mkdir rust && tar -xJf rust.tar.xz -C rust --strip-components=1 \
	&& rust/install.sh --prefix=/usr/local --disable-ldconfig \
		--components=rustc,cargo,rust-std-aarch64-unknown-linux-gnu,clippy-preview,rustfmt-preview >/dev/null \
	&& get uv.tar.gz "https://github.com/astral-sh/uv/releases/download/$UV_VERSION/uv-aarch64-unknown-linux-gnu.tar.gz" "$UV_SHA256" \
	&& tar -xzf uv.tar.gz -C /usr/local/bin --strip-components=1 --no-same-owner \
	&& token=$(curl -fsSL "https://ghcr.io/token?service=ghcr.io&scope=repository:homebrew/core/libkrun:pull" | jq -r .token) \
	&& curl -fsSL -H "Authorization: Bearer $token" -o krun.tar.gz "https://ghcr.io/v2/homebrew/core/libkrun/blobs/sha256:$KRUN_SHA256" \
	&& echo "$KRUN_SHA256  krun.tar.gz" | sha256sum -c --quiet \
	&& mkdir krun && tar -xzf krun.tar.gz -C krun --strip-components=2 --no-same-owner \
	&& install -m 0644 krun/include/*.h /usr/local/include/ \
	&& cp -P krun/lib/libkrun.so* /usr/local/lib/ && chmod 0755 /usr/local/lib/libkrun.so.* && ldconfig \
	&& mkdir -p /usr/local/lib/pkgconfig \
	&& printf 'prefix=/usr/local\nName: libkrun\nDescription: libkrun, from the Homebrew build\nVersion: %s\nLibs: -L${prefix}/lib -lkrun\nCflags: -I${prefix}/include\n' \
		"$KRUN_VERSION" >/usr/local/lib/pkgconfig/libkrun.pc \
	&& rm -rf /tmp/*

COPY profile.sh /etc/profile.d/dev.sh

# The image has the Go that a go.mod needs, so Go must not fetch another one.
ENV GOTOOLCHAIN=local

# The build fails here if a program does not start.
RUN go version && node --version && npm --version && cargo --version && cargo clippy --version && uv --version \
	&& python3 --version && pkg-config --modversion libkrun && ldd /usr/local/lib/libkrun.so.1 | { ! grep 'not found'; }

CMD ["bash", "-l"]
