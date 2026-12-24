# Straddle images

OCI images for [Straddle](https://github.com/virtualplain/straddle) microVMs. Straddle runs any OCI image for Linux on ARM, so these are only a convenience.

| Image | Contents |
| --- | --- |
| `virtualplain/straddle-dev` | Debian 13 with Go, Node.js, Rust, Python, `uv`, a C and C++ toolchain, libkrun, and common command line tools. It can build Straddle |

```sh
straddle run --image virtualplain/straddle-dev
```

To use it for each new microVM:

```sh
straddle image default virtualplain/straddle-dev
```

The images hold no part of Straddle and no Claude Code. Straddle adds both at the start of a microVM. They have no `sudo`, because a microVM gives no program more rights. Install a program in your home directory, for example with `npm install -g`, `uv tool install` or `cargo install`, or add it to your own image:

```dockerfile
FROM virtualplain/straddle-dev
RUN apt-get update && apt-get install -y postgresql-client
```

## Build and test

```sh
docker build --platform linux/arm64 -t straddle-dev straddle-dev
docker save straddle-dev | straddle image import -
straddle run --image straddle-dev
```

To update a tool, change its version and its SHA-256 in `straddle-dev/Dockerfile`.

## Publish

A push to `main` that changes `straddle-dev/` builds the image and pushes it to Docker Hub, with the tag `latest` and with a tag that never moves, such as `20261224-1a2b3c4`. The workflow needs the repository secret `DOCKERHUB_TOKEN`: a Docker Hub access token of the account `virtualplain` with read and write rights.
