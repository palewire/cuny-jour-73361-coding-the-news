.DEFAULT_GOAL := help

.PHONY: help bootstrap serve check build test lighthouse verify workflow-check

help: ## Show available commands
	@awk 'BEGIN {FS = ":.*## "}; /^[a-zA-Z0-9_-]+:.*## / {printf "%-18s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

bootstrap: ## Install locked dependencies
	npm ci

serve: ## Start the development server
	npm run dev

check: ## Type check and lint
	npm run lint

build: ## Build the static site into build/
	npm run build

test: ## Run the browser tests (build first)
	npx playwright test

lighthouse: ## Run Lighthouse CI (build first)
	npm run lighthouse

workflow-check: ## Lint the GitHub workflows with actionlint
	actionlint

verify: check build test ## Run every check the CI runs, except Lighthouse
