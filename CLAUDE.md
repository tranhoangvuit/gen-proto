# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Protocol Buffers code generation project using Buf. It generates Go, Ruby, and Java code from proto definitions, along with markdown documentation.

## Build Commands

All commands use Docker via Make:

```bash
make build      # Build the Docker image (required before other commands)
make generate   # Generate Go, Ruby, and Java code from proto files
make lint       # Lint proto files using buf lint (STANDARD rules)
make format     # Check proto file formatting
make breaking   # Check for breaking changes against main branch (FILE rules)
make clean      # Remove generated files (deletes gen/ directory)
```

## Architecture

- **Proto source**: `proto/` directory, organized by `{service}/v{version}/` (e.g., `proto/category/v1/category.proto`)
- **Generated output**: `gen/` directory with subdirectories for each language (`gen/go/`, `gen/ruby/`, `gen/java/`)
- **Documentation**: Auto-generated to `docs/README.md`

### Services

- **CategoryService** (`proto/category/v1/`) — Product catalog queries (ListProducts)
- **NotificationService** (`proto/notification/v1/`) — Internal gRPC service for realtime notifications (PublishEvent, PublishBatchEvents). Used by gen-realtime.

### Buf Configuration

- `buf.yaml`: Module configuration with STANDARD lint rules and FILE breaking change detection
- `buf.gen.yaml`: Code generation plugins (protoc-gen-go, protoc builtin ruby/java, protoc-gen-doc)

### Docker-based Generation

The Dockerfile creates a container with buf, protoc, and all necessary plugins. The generation runs inside Docker to ensure consistent tooling across environments.
