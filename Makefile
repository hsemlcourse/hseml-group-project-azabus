.PHONY: lint format test clean

lint:
	@echo "Running flake8..."
	flake8 src/ --max-line-length=120 --ignore=E203,W503
	@echo "Lint completed!"

format:
	@echo "Formatting with black..."
	black src/ --line-length=100
	@echo "Formatting completed!"

test:
	@echo "Running tests..."
	pytest tests/ -v
	@echo "Tests completed!"

clean:
	@echo "Cleaning cache..."
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete
	@echo "Clean completed!"

all: lint test