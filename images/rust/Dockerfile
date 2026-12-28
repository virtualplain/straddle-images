# Rust with clippy, rustfmt and rust-analyzer.
FROM rust:1.100-trixie@sha256:d8efef4176c256ac3b3a94cb964ce570e37906df5a818b4e8a0993a886b5932f AS rust
RUN rustup component add clippy rustfmt rust-analyzer rust-src

FROM straddle-base
# The user of a microVM has the UID 1000. rustup writes here when the user adds a target or another toolchain.
COPY --from=rust --chown=1000:1000 /usr/local/rustup /usr/local/rustup
# These are rustup and its links. What the user installs with cargo goes to ~/.cargo.
COPY --from=rust /usr/local/cargo/bin/ /usr/local/bin/
ENV RUSTUP_HOME=/usr/local/rustup
