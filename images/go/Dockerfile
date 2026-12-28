# Go with gopls and golangci-lint.
FROM golang:1.27-trixie@sha256:9e90ede802d84ae4c908cea5ebd9751386bd5c925d94e51c45b38844341e4e50 AS go
# renovate: datasource=go depName=golang.org/x/tools/gopls
ARG GOPLS_VERSION=v0.25.0
RUN CGO_ENABLED=0 GOBIN=/out go install "golang.org/x/tools/gopls@$GOPLS_VERSION"

FROM golangci/golangci-lint:v2.16.0@sha256:8e228091f8898f4c47250baee41ec2a45efe3a4e8d34872a3d041b05ce86ff93 AS lint

FROM straddle-base
COPY --from=go /usr/local/go /usr/local/go
COPY --from=go /out/gopls /usr/local/bin/
COPY --from=lint /usr/bin/golangci-lint /usr/local/bin/
RUN ln -s /usr/local/go/bin/go /usr/local/go/bin/gofmt /usr/local/bin/
