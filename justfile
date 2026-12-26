# List available recipes
default:
    @just --list

# Lint, tests with coverage and the compiled-prompt check, as in CI
check: lint coverage prompts-check

# Run the tests
test *args:
    uv run pytest {{args}}

# Run the tests with a coverage report; fails below the threshold in pyproject.toml
coverage:
    uv run pytest --cov --cov-report=term-missing

# Check lint and formatting; changes nothing
lint:
    uv run ruff check .
    uv run ruff format --check .

# Fix lint findings and format
format:
    uv run ruff check --fix .
    uv run ruff format .

# Verify the compiled prompt artifacts
prompts-check:
    uv run python scripts/compile_prompts.py --check

# Build the sdist and wheel
build:
    uv build

# Remove caches and build output; keeps .venv
clean:
    rm -rf dist .pytest_cache .ruff_cache .coverage
