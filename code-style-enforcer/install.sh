#!/bin/bash

# Code Style Enforcer Agent - Installation Script
# This script installs the Code Style Enforcer agent for Claude Code

set -e

CLAUDE_DIR="${HOME}/.claude"
PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=========================================="
echo "Code Style Enforcer Agent - Installer"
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
mkdir -p "$CLAUDE_DIR/agents"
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

# Install agent file
echo ""
echo "📦 Installing agent..."
AGENT_SRC="$PACKAGE_DIR/agents/code-style-enforcer.md"
AGENT_DEST="$CLAUDE_DIR/agents/code-style-enforcer.md"

if [ -f "$AGENT_SRC" ]; then
    backup_if_exists "$AGENT_DEST"
    cp "$AGENT_SRC" "$AGENT_DEST"
    echo "   ✅ Agent installed: $AGENT_DEST"
else
    echo "   ❌ Agent file not found: $AGENT_SRC"
    exit 1
fi

# Install slash command
echo ""
echo "📦 Installing slash command..."
COMMAND_SRC="$PACKAGE_DIR/commands/code-style.md"
COMMAND_DEST="$CLAUDE_DIR/commands/code-style.md"

if [ -f "$COMMAND_SRC" ]; then
    backup_if_exists "$COMMAND_DEST"
    cp "$COMMAND_SRC" "$COMMAND_DEST"
    echo "   ✅ Slash command installed: $COMMAND_DEST"
else
    echo "   ❌ Command file not found: $COMMAND_SRC"
    exit 1
fi

# Install configuration
echo ""
echo "📦 Installing configuration..."
CONFIG_SRC="$PACKAGE_DIR/code-style-config.json"
CONFIG_DEST="$CLAUDE_DIR/code-style-config.json"

if [ -f "$CONFIG_SRC" ]; then
    if [ -f "$CONFIG_DEST" ]; then
        echo "   ⚠️  Configuration file already exists."
        read -p "   Overwrite? (y/n) " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            backup_if_exists "$CONFIG_DEST"
            cp "$CONFIG_SRC" "$CONFIG_DEST"
            echo "   ✅ Configuration installed: $CONFIG_DEST"
        else
            echo "   ⏭️  Keeping existing configuration"
        fi
    else
        cp "$CONFIG_SRC" "$CONFIG_DEST"
        echo "   ✅ Configuration installed: $CONFIG_DEST"
    fi
else
    echo "   ❌ Configuration file not found: $CONFIG_SRC"
    exit 1
fi

# Copy README for reference
echo ""
echo "📄 Installing documentation..."
if [ -f "$PACKAGE_DIR/README.md" ]; then
    cp "$PACKAGE_DIR/README.md" "$CLAUDE_DIR/CODE_STYLE_AGENT_README.md"
    echo "   ✅ Documentation installed: $CLAUDE_DIR/CODE_STYLE_AGENT_README.md"
fi

# Verify installation
echo ""
echo "🔍 Verifying installation..."
ERRORS=0

if [ ! -f "$AGENT_DEST" ]; then
    echo "   ❌ Agent file not found"
    ERRORS=$((ERRORS + 1))
else
    echo "   ✅ Agent file verified"
fi

if [ ! -f "$COMMAND_DEST" ]; then
    echo "   ❌ Command file not found"
    ERRORS=$((ERRORS + 1))
else
    echo "   ✅ Command file verified"
fi

if [ ! -f "$CONFIG_DEST" ]; then
    echo "   ❌ Configuration file not found"
    ERRORS=$((ERRORS + 1))
else
    echo "   ✅ Configuration file verified"
fi

echo ""
echo "=========================================="
if [ $ERRORS -eq 0 ]; then
    echo "✅ Installation completed successfully!"
    echo "=========================================="
    echo ""
    echo "🚀 Quick Start:"
    echo "   1. Open Claude Code"
    echo "   2. Type: /code-style"
    echo "   3. Follow the prompts"
    echo ""
    echo "📖 Documentation:"
    echo "   $CLAUDE_DIR/CODE_STYLE_AGENT_README.md"
    echo ""
    echo "⚙️  Configuration:"
    echo "   $CONFIG_DEST"
    echo ""
    echo "🎉 Happy coding with clean code style!"
else
    echo "❌ Installation completed with $ERRORS error(s)"
    echo "=========================================="
    echo ""
    echo "Please check the errors above and try again."
    exit 1
fi
