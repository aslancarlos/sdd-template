# Tasks runner. Replace bodies with your stack's commands.
.PHONY: help install test lint format run clean spec

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN{FS=":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

install: ## Install dependencies
	@echo "TODO: replace with your installer (uv sync / pnpm install / go mod download / cargo fetch)"

test: ## Run the test suite
	@echo "TODO: replace with your test runner (pytest / vitest / go test ./... / cargo test)"

lint: ## Lint + format check
	@echo "TODO: replace with your linter (ruff check . / biome check . / golangci-lint run / cargo clippy)"

format: ## Auto-format the code
	@echo "TODO: replace with your formatter (ruff format . / biome format --write . / gofmt -w . / cargo fmt)"

run: ## Run the application locally
	@echo "TODO: replace with your run command"

clean: ## Remove build artifacts and caches
	@echo "TODO: replace with your clean target"

spec: ## Scaffold a new spec from templates. Usage: make spec NAME=my-feature
	@if [ -z "$(NAME)" ]; then echo "Usage: make spec NAME=my-feature"; exit 1; fi
	@NEXT=$$(ls specs/ 2>/dev/null | grep -E '^[0-9]{3}-' | sort | tail -1 | cut -c1-3); \
	NEXT=$$(printf "%03d" $$((10#$${NEXT:-000} + 1))); \
	DIR="specs/$$NEXT-$(NAME)"; \
	mkdir -p "$$DIR"; \
	cp specs/templates/spec.md  "$$DIR/spec.md"; \
	cp specs/templates/plan.md  "$$DIR/plan.md"; \
	cp specs/templates/tasks.md "$$DIR/tasks.md"; \
	echo "Created $$DIR/"
