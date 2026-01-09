# Project Templates

Quick-start templates for Python, Julia, C++, and Zig with modern development tools.

## Usage

```bash
./create-python-project.sh
./create-julia-project.sh
./create-cpp-project.sh
./create-zig-project.sh
```

## Tools Included

- **Python**: uv, ruff, ty, pytest, poethepoet, pre-commit
- **Julia**: JuliaFormatter, Aqua, JET, pre-commit
- **C++**: CMake, Ninja, clang-format, clang-tidy, clangd, GoogleTest, pre-commit
- **Zig**: zig build system, zigfmt, pre-commit

## Prerequisites

- **Python**: [uv](https://github.com/astral-sh/uv)
- **Julia**: Julia 1.11+, Python (for pre-commit)
- **C++**: CMake, Ninja, clang-format, clang-tidy, clangd, Python (for pre-commit)
- **Zig**: Zig 0.13+, Python (for pre-commit)

All templates require `pre-commit`: `pip install pre-commit`
