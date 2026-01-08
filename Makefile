.PHONY: build generate lint format breaking clean help

IMAGE_NAME := buf-gen
DOCKER_RUN := docker run --rm -v $(PWD)/gen:/workspace/gen -v $(PWD)/docs:/workspace/docs $(IMAGE_NAME)

# Build the Docker image
build:
	docker build -t $(IMAGE_NAME) .

# Generate Go and Ruby code from proto files
generate: build
	$(DOCKER_RUN) buf generate

# Lint proto files
lint: build
	$(DOCKER_RUN) buf lint

# Format proto files
format: build
	$(DOCKER_RUN) buf format -d

# Check for breaking changes against main branch
breaking: build
	$(DOCKER_RUN) buf breaking --against '.git#branch=main'

# Clean generated files
clean:
	rm -rf gen/

# Show help
help:
	@echo "Available targets:"
	@echo "  build     - Build the Docker image"
	@echo "  generate  - Generate Go and Ruby code from proto files"
	@echo "  lint      - Lint proto files"
	@echo "  format    - Check proto file formatting"
	@echo "  breaking  - Check for breaking changes against main branch"
	@echo "  clean     - Remove generated files"
	@echo "  help      - Show this help message"
