# Project Templates

Quick-start templates for Python, Julia, C++, and Zig with modern development tools.

## Usage

```bash
mise run new-python project=my-app
mise run new-julia project=my-pkg
mise run new-cpp project=my-app
mise run new-zig project=my-app
```

## Tools Included

- **Python**: uv, ruff, ty, pytest, mise, prek
- **Julia**: JuliaFormatter, Aqua, JET, mise, prek
- **C++**: CMake, Ninja, clang-format, clang-tidy, clangd, GoogleTest, mise, prek
- **Zig**: zig build system, zig fmt, mise, prek

## Prerequisites

- [mise](https://mise.jdx.dev/) - Task runner and environment manager
- [prek](https://github.com/j178/prek) - Git hooks (drop-in pre-commit replacement)
- **Python**: [uv](https://github.com/astral-sh/uv)
- **Julia**: Julia 1.11+
- **C++**: CMake, Ninja, clang-format, clang-tidy, clangd
- **Zig**: Zig 0.13+
