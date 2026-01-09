# Zig Project Template

Minimal Zig project with formatting and pre-commit hooks.

## What's Included

- **zig build system** - Standard build configuration
- **zigfmt** - Automatic code formatting
- **pre-commit** - Git hooks for formatting

## Prerequisites

- Zig 0.13+
- Python (for pre-commit)

## Key Commands

```bash
# Setup (after project creation)
git init && pre-commit install  # Set up git and hooks

# Build & Run
zig build
zig build run

# Test
zig build test

# Format
zig fmt .
```
