# Python Project Template

Python project with modern development tools using uv and mise.

## What's Included

- **uv** - Fast package management
- **ruff** - Formatting and linting
- **ty** - Type checking
- **pytest** - Testing
- **mise** - Task runner
- **prek** - Git hooks

## Prerequisites

- [uv](https://github.com/astral-sh/uv)
- [mise](https://mise.jdx.dev/)
- [prek](https://github.com/j178/prek)

## Key Commands

```bash
# Setup (after project creation)
git init && prek install

# Development
uv run main.py       # Run application
mise run format      # Format code
mise run lint        # Lint code
mise run type-check  # Type check
mise run test        # Run tests
mise run check       # Run all checks
mise tasks           # Show all tasks
```
