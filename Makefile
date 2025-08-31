.PHONY: format

format:
	@uv run ruff check --fix --select I,RUF022 .
	@uv run ruff format .
