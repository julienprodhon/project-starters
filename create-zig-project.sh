#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/zig"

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
echo "Initializing Zig project: $PROJECT_NAME"
echo

# Initialize Zig project
echo "Running zig init..."
zig init
echo "✓ Zig project initialized"
echo

# Copy template files
echo "Adding template configurations..."
cp "$TEMPLATE_DIR/.gitignore" .
cp "$TEMPLATE_DIR/.pre-commit-config.yaml" .

# Format code
echo "Formatting code..."
zig fmt .
echo "✓ Code formatted"

# Create README
cat >README.md <<EOF
# $PROJECT_NAME

Zig project with standard build system and formatting.

## Build

\`\`\`bash
zig build
\`\`\`

## Run

\`\`\`bash
zig build run
\`\`\`

## Test

\`\`\`bash
zig build test
\`\`\`

## Format

\`\`\`bash
zig fmt .
\`\`\`
EOF

echo
echo "✨ Project '$PROJECT_NAME' created successfully!"
echo
echo "Next steps:"
echo "  cd $PROJECT_PATH"
echo "  git init && pre-commit install  # Set up git and hooks"
echo "  zig build run                   # Build and run"
echo "  zig build test                  # Run tests"
