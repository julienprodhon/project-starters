# C++ Project Template

C++ project with CMake, Ninja, and modern tooling.

## What's Included

- **CMake + Ninja** - Build system
- **clang-format** - Code formatting
- **clang-tidy** - Linting
- **clangd** - Language server
- **GoogleTest** - Testing framework
- **pre-commit** - Git hooks

## Prerequisites

- CMake >= 3.20
- Ninja
- clang-format
- clang-tidy
- clangd
- Python (for pre-commit)

## Key Commands

```bash
# Setup (after project creation)
git init && pre-commit install  # Set up git and hooks

# Build
cmake -B build -G Ninja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
cmake --build build
./build/myapp

# Test
ctest --test-dir build

# Format & Lint
clang-format -i src/*.cpp include/*.h
clang-tidy src/*.cpp -- -std=c++17 -Iinclude
```
