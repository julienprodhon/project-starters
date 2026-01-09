#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/cpp"

read -p "Enter project name or path: " PROJECT_INPUT

PROJECT_NAME=$(basename "$PROJECT_INPUT")
PROJECT_PATH="$PROJECT_INPUT"

if [ -d "$PROJECT_PATH" ] && [ "$(ls -A "$PROJECT_PATH")" ]; then
  echo "Warning: Directory $PROJECT_PATH already exists and is not empty"
  read -p "Continue anyway? (y/N): " -n 1 -r
  echo
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    exit 1
  fi
fi

mkdir -p "$PROJECT_PATH"
cd "$PROJECT_PATH"

echo
echo "Initializing C++ project: $PROJECT_NAME"
echo

# Create directory structure
mkdir -p src include tests

# Copy template files
echo "Copying template files..."
cp "$TEMPLATE_DIR/.gitignore" .
cp "$TEMPLATE_DIR/.clang-format" .
cp "$TEMPLATE_DIR/.clang-tidy" .
cp "$TEMPLATE_DIR/.clangd" .
cp "$TEMPLATE_DIR/.pre-commit-config.yaml" .
cp "$TEMPLATE_DIR/src/main.cpp" src/
cp "$TEMPLATE_DIR/include/example.h" include/
cp "$TEMPLATE_DIR/tests/test_hello.cpp" tests/
cp "$TEMPLATE_DIR/tests/CMakeLists.txt" tests/

# Create CMakeLists.txt with user's project name
cat >CMakeLists.txt <<EOF
cmake_minimum_required(VERSION 3.20)
project($PROJECT_NAME VERSION 1.0.0 LANGUAGES CXX)

# Export compile_commands.json for clangd/clang-tidy
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# C++ Standard
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Compiler warnings
add_compile_options(-Wall -Wextra -Wpedantic)

# Include directory for external libraries
include_directories(include)

# Executable
add_executable($PROJECT_NAME src/main.cpp)

# Tests
enable_testing()
add_subdirectory(tests)
EOF

# Create README
cat >README.md <<EOF
# $PROJECT_NAME

C++ project with CMake, clang-format, clang-tidy, and GoogleTest.

## Build

\`\`\`bash
cmake -B build -G Ninja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
cmake --build build
./build/$PROJECT_NAME
\`\`\`

## Test

\`\`\`bash
ctest --test-dir build
\`\`\`

## Development

\`\`\`bash
clang-format -i src/*.cpp include/*.h  # Format
clang-tidy src/*.cpp -- -std=c++17 -Iinclude  # Lint
\`\`\`
EOF

echo "✓ Template files created"
echo

# Configure CMake
echo "Configuring CMake..."
if cmake -B build -G Ninja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON; then
  echo "✓ CMake configured"
else
  echo "⚠ CMake configuration failed"
  exit 1
fi

echo
echo "✨ Project '$PROJECT_NAME' created successfully!"
echo
echo "Next steps:"
echo "  cd $PROJECT_PATH"
echo "  git init && pre-commit install  # Set up git and hooks"
echo "  cmake --build build             # Build"
echo "  ./build/$PROJECT_NAME           # Run"
echo "  ctest --test-dir build          # Test"
