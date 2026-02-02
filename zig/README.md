# Zig Project Template

Zig project with standard build system.

## What's Included

- **zig build** - Build system
- **zig fmt** - Code formatting
- **mise** - Task runner
- **prek** - Git hooks

## Prerequisites

- Zig 0.13+
- [mise](https://mise.jdx.dev/)
- [prek](https://github.com/j178/prek)

## Key Commands

```bash
# Setup (after project creation)
git init && prek install

# Development
mise run build   # Build
mise run run     # Build and run
mise run test    # Run tests
mise run fmt     # Format code
mise run check   # Run all checks
mise run clean   # Clean build artifacts
mise tasks       # Show all tasks
```
