# default recipe
default:
    just --list

# Run database
[private]
@database:
    docker compose up -d

# Run development server
@run-dev:
    uv run python -m manage runserver 0.0.0.0:8000

# Install and/or update all dependencies defined in pyproject.toml
@update:
    uv sync --all-extras --all-groups --upgrade

# Run Django shell
@shell:
    uv run python -m manage shell

# Perform migration
@migrate:
    uv run python -m manage migrate

# Make migration files
@make-migrate:
    uv run python -m manage makemigrations

# Create super Admin
@create-superadmin:
    uv run python -m manage createsuperuser