# Julia Project Template

Julia project with modern development tools.

## What's Included

- **JuliaFormatter** - Code formatting (BlueStyle)
- **Aqua** - Package quality checks
- **JET** - Type analysis
- **mise** - Task runner
- **prek** - Git hooks

## Prerequisites

- Julia 1.11+
- [mise](https://mise.jdx.dev/)
- [prek](https://github.com/j178/prek)

## Key Commands

```bash
# Setup (after project creation)
git init && prek install

# Development
mise run instantiate  # Install dependencies
mise run test         # Run tests (includes Aqua + JET)
mise run format       # Format code
mise run check        # Run all checks
mise tasks            # Show all tasks
```
