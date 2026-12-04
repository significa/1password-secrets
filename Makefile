help: ## Show this help
	@egrep -h '\s##\s' $(MAKEFILE_LIST) | sort | \
	awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-21s\033[0m %s\n", $$1, $$2}'

lint: ## Lint the code according to the standards
	poetry run ruff check .
	poetry run ruff format --check .
	poetry run pyright .

format: ## Format the code according to the standards
	poetry run ruff check --fix .
	poetry run ruff format .

local-install: ## Install this package with pipx linked to this source code directory
	pipx install --editable --force .

uninstall: ## Uninstall this package from pipx (regardless of how it was installed)
	pipx uninstall 1password-secrets

install-deps: ## Install python dependencies (including dev) into the Poetry-managed venv
	poetry install
