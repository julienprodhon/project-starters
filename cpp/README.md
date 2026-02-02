# C++ Project Template

C++ project with CMake, Ninja, and modern tooling.

## What's Included

- **CMake + Ninja** - Build system
- **clang-format** - Code formatting
- **clang-tidy** - Linting
- **clangd** - Language server
- **GoogleTest** - Testing framework
- **mise** - Task runner
- **prek** - Git hooks

## Prerequisites

- CMake >= 3.20
- Ninja
- clang-format, clang-tidy, clangd
- [mise](https://mise.jdx.dev/)
- [prek](https://github.com/j178/prek)

## Key Commands

```bash
# Setup (after project creation)
git init && prek install

# Development
mise run build       # Configure and build
mise run run         # Build and run
mise run test        # Run tests
mise run format      # Format code
mise run lint        # Lint code
mise run check       # Run all checks
mise run clean       # Remove build directory
mise tasks           # Show all tasks
```
