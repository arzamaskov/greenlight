APP := greenlight

GO ?= go
DB ?= psql

DB_NAME ?= $(APP)
DB_USER ?= greenlight

.PHONY: help run db

.DEFAULT_GOAL := help

help: ## Show available commands
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z0-9_-]+:.*## / {printf "  %-12s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

run: ## Run the application (args="...")
	$(GO) run ./cmd/api $(args)

db: ## Connect to PostgreSQL
	docker compose exec postgres $(DB) -U $(DB_USER) -d $(DB_NAME)
