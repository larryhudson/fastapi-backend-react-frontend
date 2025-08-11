# Makefile for Pantry Tracker

# Default target
.PHONY: dev
dev:
	@(uv run fastapi dev backend_api/main.py) & \
	(cd frontend && npm run dev) & \
	wait


# Linting and formatting
.PHONY: lint-backend
lint-backend:
	uv run ruff check backend_api/

.PHONY: lint-frontend
lint-frontend:
	cd frontend && npm run lint

.PHONY: lint
lint: lint-backend lint-frontend

.PHONY: lint-fix
lint-fix:
	uv run ruff check --fix backend_api/

.PHONY: format
format:
	uv run ruff format backend_api/

# Type checking
.PHONY: typecheck
typecheck:
	uv run ty check backend_api/

.PHONY: check
check: lint typecheck

.PHONY: generate-api
generate-api:
	cd frontend && npm run generate-api