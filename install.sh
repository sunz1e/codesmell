#!/bin/bash

echo "Installing Codesmell..."
PROJECT_ROOT=$(pwd)
CODESCAN_DIR="$PROJECT_ROOT/.codesmell"

mkdir -p "$CODESCAN_DIR/sessions"
mkdir -p "$CODESCAN_DIR/smells"
mkdir -p "$CODESCAN_DIR/prompts"
mkdir -p "$CODESCAN_DIR/techniques"
mkdir -p "$PROJECT_ROOT/.github"

# Copy files (assuming run from the installer directory)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"

cp -r "$SCRIPT_DIR/smells/"* "$CODESCAN_DIR/smells/"
cp -r "$SCRIPT_DIR/prompts/"* "$CODESCAN_DIR/prompts/"
cp -r "$SCRIPT_DIR/techniques/"* "$CODESCAN_DIR/techniques/"
cp "$SCRIPT_DIR/index.md" "$CODESCAN_DIR/index.md"

# Setup Copilot instructions
touch "$PROJECT_ROOT/.github/copilot-instructions.md"
if ! grep -q "Codesmell Custom Commands" "$PROJECT_ROOT/.github/copilot-instructions.md"; then
    cat "$SCRIPT_DIR/copilot-instructions.md" >> "$PROJECT_ROOT/.github/copilot-instructions.md"
fi

echo "Codesmell installed successfully in .codesmell/!"
