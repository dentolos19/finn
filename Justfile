set dotenv-load
set dotenv-filename := dotenv_file
set dotenv-override

environment := ""
dotenv_file := if environment == "" { ".env" } else { ".env." + environment }

[unix]
setup: install

[windows]
setup: install
    pwsh -NoProfile -ExecutionPolicy Bypass -File setup.ps1

install:
    cd src/app && bun install --frozen-lockfile
    cd src/server && uv sync --frozen

start:
    cd src/app && bun run dev

serve:
    cd src/server && uv run python api_service.py

build:
    cd src/app && bun run build

check:
    cd src/app && bun lint --fix && bun fmt && bun check --no-script
    cd src/server && uv run ruff check --fix && uv run ruff format && uv run ty check
