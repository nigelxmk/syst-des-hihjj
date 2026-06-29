# ==============================================================================
# DCIT 208 - Software Engineering
# SThrive Network - Project Makefile
# ==============================================================================
# This Makefile maps build tasks to the chosen development stack (Node.js/npm).
# Commands must remain stable for automated evaluation and CI workflows.

.PHONY: help setup lint test run build clean

# Default action: Display help description
help:
	@echo "SThrive Network Project Makefile commands:"
	@echo "  make setup   - Install project dependencies"
	@echo "  make lint    - Run static code checks (linting/formatting)"
	@echo "  make test    - Run unit and integration tests"
	@echo "  make run     - Start the application in local development mode"
	@echo "  make build   - Create a production build of the application"
	@echo "  make clean   - Remove generated build artifacts and dependency caches"

# Setup target: Install dependencies
setup:
	@echo "Installing dependencies..."
	@if [ -f package.json ]; then \
		npm install; \
	else \
		echo "No package.json found. Initializing stub development environment."; \
		echo "Replace this with your package manager command (e.g., npm install, composer install)."; \
	fi

# Lint target: Run code syntax and quality checks
lint:
	@echo "Running code linter and quality checks..."
	@if [ -f package.json ] && grep -q '"lint"' package.json; then \
		npm run lint; \
	else \
		echo "Skipping linting: 'lint' script not configured in package.json."; \
	fi

# Test target: Run the automated test suites
test:
	@echo "Running automated test suites..."
	@if [ -f package.json ] && grep -q '"test"' package.json; then \
		npm run test; \
	else \
		echo "No tests configured. Creating a mock test run..."; \
		echo "All tests passed (mock). Configure a testing framework (e.g. Jest, Vitest, Cypress)."; \
	fi

# Run target: Spin up local server
run:
	@echo "Starting application in local development mode..."
	@if [ -f package.json ] && grep -q '"dev"' package.json; then \
		npm run dev; \
	elif [ -f package.json ] && grep -q '"start"' package.json; then \
		npm start; \
	else \
		echo "Dev script not found. Please create your application files inside 'src/' or 'app/' and run them."; \
	fi

# Build target: Compile production-ready assets
build:
	@echo "Compiling production build..."
	@if [ -f package.json ] && grep -q '"build"' package.json; then \
		npm run build; \
	else \
		echo "No build task defined in package.json. Skipping build."; \
	fi

# Clean target: Clear build caches
clean:
	@echo "Cleaning workspace artifacts..."
	@rm -rf node_modules build dist .next out
	@echo "Workspace cleaned."
