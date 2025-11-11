#!/bin/bash

# Manual Playwright Tests Manager - Installation Script
# This script installs the Manual Playwright Tests Manager commands for Claude Code

set -e

CLAUDE_DIR="${HOME}/.claude"
PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=========================================="
echo "Manual Playwright Tests Manager - Installer"
echo "=========================================="
echo ""

# Check if .claude directory exists
if [ ! -d "$CLAUDE_DIR" ]; then
    echo "⚠️  Claude Code directory not found at: $CLAUDE_DIR"
    echo "Please ensure Claude Code is installed."
    read -p "Create directory anyway? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Installation cancelled."
        exit 1
    fi
    mkdir -p "$CLAUDE_DIR"
fi

# Create necessary subdirectories
echo "📁 Creating directories..."
mkdir -p "$CLAUDE_DIR/commands"

# Backup existing files if they exist
backup_if_exists() {
    local file=$1
    if [ -f "$file" ]; then
        local backup="${file}.backup.$(date +%Y%m%d_%H%M%S)"
        echo "   💾 Backing up existing file to: $backup"
        cp "$file" "$backup"
    fi
}

# Install slash commands
echo ""
echo "📦 Installing slash commands..."

COMMANDS=(
    "create-manual-test"
    "manage-api"
    "run-manual-tests"
)

COMMAND_ERRORS=0

for cmd in "${COMMANDS[@]}"; do
    COMMAND_SRC="$PACKAGE_DIR/.claude/commands/${cmd}.md"
    COMMAND_DEST="$CLAUDE_DIR/commands/${cmd}.md"

    if [ -f "$COMMAND_SRC" ]; then
        backup_if_exists "$COMMAND_DEST"
        cp "$COMMAND_SRC" "$COMMAND_DEST"
        echo "   ✅ Command installed: /${cmd}"
    else
        echo "   ❌ Command file not found: $COMMAND_SRC"
        COMMAND_ERRORS=$((COMMAND_ERRORS + 1))
    fi
done

# Copy README for reference
echo ""
echo "📄 Installing documentation..."
if [ -f "$PACKAGE_DIR/README.md" ]; then
    cp "$PACKAGE_DIR/README.md" "$CLAUDE_DIR/MANUAL_PLAYWRIGHT_TESTS_MANAGER_README.md"
    echo "   ✅ Documentation installed: $CLAUDE_DIR/MANUAL_PLAYWRIGHT_TESTS_MANAGER_README.md"
fi

# Verify installation
echo ""
echo "🔍 Verifying installation..."
ERRORS=0

for cmd in "${COMMANDS[@]}"; do
    COMMAND_DEST="$CLAUDE_DIR/commands/${cmd}.md"
    if [ ! -f "$COMMAND_DEST" ]; then
        echo "   ❌ Command file not found: ${cmd}.md"
        ERRORS=$((ERRORS + 1))
    else
        echo "   ✅ Command verified: /${cmd}"
    fi
done

echo ""
echo "=========================================="
if [ $ERRORS -eq 0 ]; then
    echo "✅ Installation completed successfully!"
    echo "=========================================="
    echo ""
    echo "🚀 Available Commands:"
    echo "   /create-manual-test  - Create new Playwright test scaffold"
    echo "   /manage-api          - Start/stop/restart applications"
    echo "   /run-manual-tests    - Run Playwright tests"
    echo ""
    echo "📖 Documentation:"
    echo "   $CLAUDE_DIR/MANUAL_PLAYWRIGHT_TESTS_MANAGER_README.md"
    echo ""
    echo "📍 Prerequisites:"
    echo "   - manual-playwright-tests repository at ~/git/manual-playwright-tests"
    echo "   - Node.js and Playwright installed"
    echo "   - Applications available at ~/git/<app-name>"
    echo ""
    echo "🎉 Happy testing with Playwright!"
else
    echo "❌ Installation completed with $ERRORS error(s)"
    echo "=========================================="
    echo ""
    echo "Please check the errors above and try again."
    exit 1
fi
