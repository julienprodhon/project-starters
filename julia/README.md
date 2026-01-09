# Julia Project Template

Minimal Julia project with modern development tools.

## What's Included

- **JuliaFormatter** - Code formatting (BlueStyle)
- **Aqua** - Package quality checks
- **JET** - Type analysis
- **pre-commit** - Git hooks

## Prerequisites

- Julia 1.11+
- Python (for pre-commit)

## Key Commands

```bash
# Setup (after project creation)
git init && pre-commit install  # Set up git and hooks
julia --project=. -e 'using Pkg; Pkg.instantiate()'  # Install dependencies

# Development
julia --project=. -e 'using JuliaFormatter; format(".")'  # Format
julia --project=. -e 'using Pkg; Pkg.test()'  # Test (includes Aqua + JET)
pre-commit run --all-files  # Run pre-commit hooks
```
