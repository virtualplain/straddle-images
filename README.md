# Straddle images

OCI images for [Straddle](https://github.com/virtualplain/straddle) microVMs. Straddle runs any OCI image for Linux, so these are only a convenience.

Each directory in [`images/`](images) is one image for Linux on ARM64 and x86-64. The directory `images/base` makes `virtualplain/straddle-base`, and its `README.md` says what the image contains. All of them start from `straddle-base`.

```sh
straddle run --image virtualplain/straddle-base
```

To use it for each new microVM:

```sh
straddle image default virtualplain/straddle-base
```

[`straddle-dev/`](straddle-dev) is an older image for work on Straddle, for ARM64 only. It has its own workflow.

The images hold no part of Straddle and no Claude Code. Straddle adds both at the start of a microVM. They have no `sudo`, because a microVM gives no program more rights. Install a program in your home directory, for example with `npm install -g`, `uv tool install` or `cargo install`, or add it to your own image:

```dockerfile
FROM virtualplain/straddle-base
RUN apt-get update && apt-get install -y postgresql-client
```

## Build and test

```sh
IMAGE=base docker buildx bake --load
scripts/test-image base straddle-base
docker save straddle-base | straddle image import -
straddle run --image straddle-base
```

The build uses the CPU of your computer. For the other one, add `--set '*.platform=linux/amd64'`.

## Add an image

Make a directory in `images/` with these files. The build finds it with no other change.

- `Dockerfile`, which starts with `FROM straddle-base`. Copy tools from official images, with a digest, because one digest is for both CPUs.
- `test.sh`, which runs in a login shell as UID 1000 with no root rights.
- `README.md`, which says what the image contains.
- `variants`, only if the image has more than one version. Each line is a version, a tag and the build argument `VARIANT`. The first one is also `latest`.

## Publish

A push to `main` that changes an image builds and tests all images on both CPUs, and pushes them to Docker Hub. Each gets the tag `latest` and a tag that never moves, such as `20261224-1a2b3c4-7`. If the build or the test fails on one CPU, the old tag stays. Each image has an SBOM, which is a list of its contents.

The workflows need the repository secret `DOCKERHUB_TOKEN`: a Docker Hub access token of the account `virtualplain` with read and write rights.
