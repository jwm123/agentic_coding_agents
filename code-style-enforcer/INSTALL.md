# Code Style Enforcer Agent - Installation Guide

## Quick Install (Recommended)

### Option 1: Automated Install Script

```bash
# Download and run the install script
curl -O https://[your-repo]/install.sh
chmod +x install.sh
./install.sh
```

Or if you have the package locally:
```bash
cd code-style-enforcer-package
./install.sh
```

### Option 2: Manual Install

1. **Copy Agent File**
   ```bash
   cp agents/code-style-enforcer.md ~/.claude/agents/
   ```

2. **Copy Slash Command**
   ```bash
   cp commands/code-style.md ~/.claude/commands/
   ```

3. **Copy Configuration**
   ```bash
   cp code-style-config.json ~/.claude/
   ```

4. **Verify Installation**
   ```bash
   ls ~/.claude/agents/code-style-enforcer.md
   ls ~/.claude/commands/code-style.md
   ls ~/.claude/code-style-config.json
   ```

## Quick Start

After installation, open Claude Code and type:
```
/code-style
```

The agent will guide you through the rest!

## Configuration

Edit `~/.claude/code-style-config.json` to customize:
- Test naming patterns
- Exclude directories
- Auto-fix behavior
- Project-specific abbreviations

## Verification

Test the installation:
```
# In Claude Code
/code-style

# You should see:
"What scope should I analyze?"
```

If you see this prompt, installation was successful! ✅

## Troubleshooting

### Command not found
- Make sure files are in `~/.claude/` directory
- Check that slash command has `.md` extension
- Restart Claude Code

### Agent doesn't load
- Verify agent file is in `~/.claude/agents/`
- Check file permissions (should be readable)
- Look for syntax errors in the agent file

## Uninstall

To remove the agent:
```bash
rm ~/.claude/agents/code-style-enforcer.md
rm ~/.claude/commands/code-style.md
rm ~/.claude/code-style-config.json
```

## Updates

To update to a new version:
1. Back up your config: `cp ~/.claude/code-style-config.json ~/.claude/code-style-config.json.backup`
2. Run the install script again
3. Merge your custom settings back into the new config

## Support

For issues or questions:
- Check the README.md for usage examples
- Review the agent file for customization options
- Refer to Claude Code documentation for general agent help

## System Requirements

- Claude Code installed
- Git (optional, for modified files detection)
- Java/Maven project (for Java-specific features)

## What Gets Installed

```
~/.claude/
├── agents/
│   └── code-style-enforcer.md          # Main agent logic
├── commands/
│   └── code-style.md                   # Slash command
└── code-style-config.json              # Configuration file
```

## Next Steps

1. Read the README.md for usage examples
2. Try running `/code-style` on a test project
3. Customize the config file for your team's needs
4. Share with your team!

---

**Happy coding with clean, consistent code style!** 🎉
