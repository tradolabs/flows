# syntax=docker/dockerfile:1
FROM docker:29-cli AS docker-cli

FROM rust:1.99-alpine3.23 AS builder
RUN apk add --no-cache build-base cmake git openssl-dev perl pkgconf zlib-dev
ENV CARGO_PROFILE_RELEASE_STRIP=symbols
ENV RUSTFLAGS="-C target-feature=-crt-static"
WORKDIR /src
COPY Cargo.toml Cargo.lock ./
COPY apps ./apps
COPY packages ./packages
COPY plugins ./plugins
ARG TARGETARCH
RUN --mount=type=cache,target=/usr/local/cargo/registry \
    --mount=type=cache,target=/usr/local/cargo/git \
    --mount=type=cache,id=flows-musl-${TARGETARCH},target=/src/target,sharing=locked \
    cargo build --locked --release -p flows-controller \
    && mkdir -p /out \
    && cp target/release/flows-controller /out/flows-controller

FROM alpine:3.23 AS runtime
RUN apk add --no-cache ca-certificates libgcc libssl3 zlib && mkdir -p /data/.flows
COPY --from=docker-cli /usr/local/bin/docker /usr/local/bin/docker
COPY --from=builder /out/flows-controller /usr/local/bin/flows-controller
ENV HOME=/data
WORKDIR /data
VOLUME ["/data/.flows"]
EXPOSE 3000
ENTRYPOINT ["flows-controller"]
