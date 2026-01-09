# Python Project Template

Python project with modern development tools using uv.

## What's Included

- **uv** - Fast package management
- **ruff** - Formatting and linting
- **ty** - Type checking
- **pytest** - Testing
- **poethepoet** - Task runner
- **pre-commit** - Git hooks

## Prerequisites

- [uv](https://github.com/astral-sh/uv)
- Python (for pre-commit)

## Key Commands

```bash
# Setup (after project creation)
git init && pre-commit install  # Set up git and hooks

# Development
uv run main.py        # Run application
uv run poe format     # Format code
uv run poe lint       # Lint code
uv run poe type-check # Type check
uv run poe test       # Run tests
uv run poe check      # Run all checks
uv run poe            # Show all tasks
```
