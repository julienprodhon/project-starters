#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/julia"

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

echo
echo "Initializing Julia project: $PROJECT_NAME"
echo

# Get author info from git config
AUTHOR_NAME=$(git config user.name 2>/dev/null || echo "Unknown")
AUTHOR_EMAIL=$(git config user.email 2>/dev/null || echo "unknown@example.com")

# Ensure PkgTemplates is available
echo "Ensuring PkgTemplates.jl is installed..."
julia -e 'using Pkg; Pkg.add("PkgTemplates")' >/dev/null 2>&1

# Create project using PkgTemplates
cd "$SCRIPT_DIR"
julia -e "
using PkgTemplates

template = Template(;
    authors=\"$AUTHOR_NAME <$AUTHOR_EMAIL>\",
    julia=v\"1.11\",
    dir=\"$(dirname "$PROJECT_PATH")\",
    plugins=[
        !Git,
        !GitHubActions,
        !CompatHelper,
        !TagBot,
        !Dependabot,
        License(; name=\"MIT\"),
        Tests(; project=true, aqua=true, jet=true),
        Formatter(; style=\"blue\"),
    ],
)

template(\"$PROJECT_NAME\")
" >/dev/null

echo "✓ Project structure created"

# Copy template files
cp "$TEMPLATE_DIR/.pre-commit-config.yaml" "$PROJECT_PATH/"
cp "$TEMPLATE_DIR/.gitignore" "$PROJECT_PATH/"

echo
echo "✨ Project '$PROJECT_NAME' created successfully!"
echo
echo "Next steps:"
echo "  cd $PROJECT_PATH"
echo "  git init && pre-commit install                        # Set up git and hooks"
echo "  julia --project=. -e 'using Pkg; Pkg.instantiate()'  # Install dependencies"
echo "  julia --project=. -e 'using Pkg; Pkg.test()'         # Run tests"
