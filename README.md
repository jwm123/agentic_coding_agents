# Agentic Coding Agents

A collection of intelligent coding agents and commands for Claude Code.

This repository contains specialized agentic coding assistants designed to automate and streamline software development tasks. Each agent provides intelligent automation for specific development workflows.

## Quick Start

View all available agents:
```bash
/agents
```

Or read the comprehensive documentation:
- **[AGENTS.md](./AGENTS.md)** - Complete agent documentation, usage guide, and installation instructions

## Available Agents

### 1. Code Style Enforcer (`/code-style`)
Automated code style enforcement and refactoring for Java codebases.

**Key Features:**
- Enforces Parchment Google Style guidelines
- Fixes test naming convention violations
- Expands abbreviated variable names
- Corrects formatting issues
- Validates changes with automated tests

**Quick Usage:**
```bash
/code-style modified    # Analyze modified files only
/code-style entire      # Analyze entire project
```

[Learn more →](./code-style-enforcer/README.md)

### 2. Abbreviation Manager (`/manage-abbreviations`)
Manages common abbreviation mappings for code style enforcement.

**Key Features:**
- List, add, remove abbreviation mappings
- Search for specific abbreviations
- Export/import for team sharing
- Project-specific customization

**Quick Usage:**
```bash
/manage-abbreviations list              # Show all abbreviations
/manage-abbreviations add wqi = workQueueItem
```

[Learn more →](./code-style-enforcer/ABBREVIATION_MANAGEMENT.md)

## Installation

### Quick Install
```bash
cd ~/git
git clone <repository-url> agentic_coding_agents
cd agentic_coding_agents/code-style-enforcer
./install.sh
```

### Verify Installation
```bash
/code-style --help
/manage-abbreviations --help
```

For detailed installation instructions, see [AGENTS.md#installation](./AGENTS.md#installation).

## Documentation

- **[AGENTS.md](./AGENTS.md)** - Comprehensive agent documentation
- **[code-style-enforcer/README.md](./code-style-enforcer/README.md)** - Code style enforcer details
- **[code-style-enforcer/INSTALL.md](./code-style-enforcer/INSTALL.md)** - Installation guide
- **[code-style-enforcer/CHANGELOG.md](./code-style-enforcer/CHANGELOG.md)** - Version history

## Usage Examples

### Fix Code Style Issues
```bash
# Analyze and fix modified files
/code-style modified

# Review findings, then apply fixes
# Agent will:
# 1. Show detailed report
# 2. Ask for confirmation
# 3. Apply fixes
# 4. Run tests
# 5. Provide summary
```

### Manage Abbreviations
```bash
# List current abbreviations
/manage-abbreviations list

# Add domain-specific abbreviation
/manage-abbreviations add acct = account

# Export for team sharing
/manage-abbreviations export
```

## Contributing

Contributions are welcome! To add new agents:

1. Create agent directory structure
2. Define agent behavior in `agents/*.md`
3. Create slash command in `commands/*.md`
4. Add documentation
5. Submit PR

See [AGENTS.md#contributing](./AGENTS.md#contributing) for detailed guidelines.

## Roadmap

### Planned Agents
- Test Coverage Enforcer
- Documentation Generator
- Dependency Auditor
- API Contract Validator
- Database Migration Assistant
- Git Workflow Helper

See [AGENTS.md#roadmap](./AGENTS.md#roadmap) for complete roadmap.

## Support

- **Issues:** [GitHub Issues](https://github.com/your-org/agentic_coding_agents/issues)
- **Documentation:** [AGENTS.md](./AGENTS.md)
- **Discussions:** [GitHub Discussions](https://github.com/your-org/agentic_coding_agents/discussions)

## License

Apache License 2.0 - See [LICENSE](./LICENSE) for details.