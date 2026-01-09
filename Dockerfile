FROM bufbuild/buf:latest AS buf

FROM golang:1.25-alpine

# Install dependencies
RUN apk add --no-cache \
    protobuf \
    protobuf-dev \
    ruby

# Copy buf binary from official image
COPY --from=buf /usr/local/bin/buf /usr/local/bin/buf

# Install Go protoc plugins
RUN go install google.golang.org/protobuf/cmd/protoc-gen-go@latest && \
    go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest && \
    go install github.com/pseudomuto/protoc-gen-doc/cmd/protoc-gen-doc@latest

WORKDIR /workspace

# Copy proto files and buf configuration
COPY buf.yaml buf.gen.yaml ./
COPY proto/ ./proto/

# Default command: generate code
CMD ["buf", "generate"]
