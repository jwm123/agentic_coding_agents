# Agentic Coding Agents

A comprehensive collection of intelligent coding agents for Claude Code that help automate and streamline software development tasks.

## Overview

This repository provides specialized agents that can be invoked via slash commands in Claude Code. Each agent is designed to perform specific development tasks with intelligence and automation.

## Available Agents

### 1. Code Style Enforcer

**Purpose:** Automated code style enforcement and refactoring for Java codebases.

**Command:** `/code-style`

**Capabilities:**
- Enforces Parchment Google Style guidelines
- Fixes test naming convention violations
- Expands abbreviated variable names to descriptive names
- Corrects formatting issues (blank lines, spacing, indentation)
- Organizes imports according to style guide
- Runs tests to verify changes don't break functionality

**When to Use:**
- Before creating pull requests
- After completing new features
- When onboarding to a codebase with style standards
- During code review preparation
- When refactoring legacy code

**Test Naming Standard:**
```java
{methodName}_When_{scenario}_Expect_{result}

// Examples:
✅ handleCreate_When_ValidDTO_Expect_DoCreateCalled()
✅ findUser_When_UserNotFound_Expect_ThrowsNotFoundException()
❌ handleCreate_then_doCreateCalled() // Wrong format
❌ testHandleCreate() // No structure
```

**Variable Naming Standard:**
- Use descriptive, full-word names
- Avoid abbreviations (except common industry standards like DTO, ID, URL)
- Expand domain-specific abbreviations using the abbreviation manager

**Documentation:** [code-style-enforcer/agents/code-style-enforcer.md](./code-style-enforcer/agents/code-style-enforcer.md)

---

### 2. Abbreviation Manager

**Purpose:** Manages common abbreviation mappings used by the Code Style Enforcer.

**Command:** `/manage-abbreviations`

**Capabilities:**
- List all configured abbreviation mappings
- Add new abbreviations with their full expansions
- Remove obsolete abbreviations
- Search for specific abbreviations
- Export abbreviations for team sharing
- Import abbreviations from files
- Reset to default abbreviation set

**When to Use:**
- Setting up code style enforcement for a new project
- Adding domain-specific abbreviations
- Sharing abbreviation standards across team
- Customizing style rules for your organization
- Auditing current abbreviation mappings

**Common Operations:**
```bash
# List all abbreviations
/manage-abbreviations list

# Add a new abbreviation
/manage-abbreviations add wqi = workQueueItem

# Remove an abbreviation
/manage-abbreviations remove temp

# Search for abbreviations
/manage-abbreviations search service

# Export for team sharing
/manage-abbreviations export
```

**Configuration Location:** `~/.claude/code-style-config.json`

**Documentation:** [code-style-enforcer/agents/abbreviation-manager.md](./code-style-enforcer/agents/abbreviation-manager.md)

---

## Installation

### Prerequisites
- Claude Code CLI installed
- Git repository (for code style features)
- Java 17+ (for Java code style enforcement)
- Maven (for running Java tests)

### Quick Setup

1. **Clone the Repository:**
```bash
cd ~/git
git clone https://github.com/your-org/agentic_coding_agents.git
```

2. **Install Code Style Enforcer:**
```bash
cd agentic_coding_agents/code-style-enforcer
./install.sh
```

This will:
- Create `~/.claude/` directory structure
- Install slash commands
- Set up default abbreviation mappings
- Configure code style rules

3. **Verify Installation:**
```bash
# Check available commands
claude --help

# Test the code style command
/code-style --help
```

### Manual Installation

If you prefer manual setup:

```bash
# Create Claude Code directory structure
mkdir -p ~/.claude/commands
mkdir -p ~/.claude/agents

# Link slash commands
ln -sf ~/git/agentic_coding_agents/code-style-enforcer/commands/code-style.md \
  ~/.claude/commands/code-style.md

ln -sf ~/git/agentic_coding_agents/code-style-enforcer/commands/manage-abbreviations.md \
  ~/.claude/commands/manage-abbreviations.md

# Copy agent definitions
cp ~/git/agentic_coding_agents/code-style-enforcer/agents/code-style-enforcer.md \
  ~/.claude/agents/code-style-enforcer.md

cp ~/git/agentic_coding_agents/code-style-enforcer/agents/abbreviation-manager.md \
  ~/.claude/agents/abbreviation-manager.md

# Create default config
cp ~/git/agentic_coding_agents/code-style-enforcer/.claude/code-style-config.json \
  ~/.claude/code-style-config.json
```

## Usage Guide

### Basic Workflow

1. **Analyze Code Style:**
```bash
# Analyze entire project
/code-style

# Or analyze modified files only
/code-style modified
```

2. **Review Findings:**
The agent will present a report showing:
- Test naming violations
- Variable naming issues
- Formatting problems
- Severity levels (CRITICAL, HIGH, MEDIUM)

3. **Apply Fixes:**
Choose from options:
- Fix all issues automatically
- Fix only CRITICAL and HIGH severity
- Review and select which to fix
- Generate report only (no changes)

4. **Verify Results:**
The agent automatically:
- Runs tests to verify functionality
- Creates a backup branch
- Provides a summary of changes
- Offers to commit changes

### Advanced Features

#### Scope Selection
```bash
# Entire project
/code-style entire

# Modified files from git diff
/code-style modified

# Specific module
/code-style module user-service-webservice

# Specific files
/code-style files src/main/java/com/example/Service.java
```

#### Incremental Mode
For large codebases:
- Fix one module at a time
- Fix by severity (CRITICAL → HIGH → MEDIUM)
- Fix by type (tests → variables → formatting)

#### Custom Configuration
Create `.claude/code-style-config.json` in your project:
```json
{
  "testNamingPattern": "{method}_When_{scenario}_Expect_{result}",
  "excludePatterns": ["**/generated/**", "**/target/**"],
  "variableNameMinLength": 4,
  "autoFixSeverity": ["CRITICAL", "HIGH"],
  "runTestsAfterFix": true,
  "createBackupBranch": true,
  "commonAbbreviationsToExpand": {
    "wqi": "workQueueItem",
    "cfg": "configuration",
    "mgr": "manager"
  }
}
```

## Team Adoption

### Sharing Configuration

1. **Export Team Abbreviations:**
```bash
/manage-abbreviations export --format json --output team-abbreviations.json
```

2. **Commit to Repository:**
```bash
mkdir -p .claude
cp ~/.claude/code-style-config.json .claude/
git add .claude/code-style-config.json
git commit -m "docs: add team code style configuration"
```

3. **Team Members Import:**
```bash
/manage-abbreviations import .claude/code-style-config.json
```

### Pre-commit Hook (Optional)

Add to `.git/hooks/pre-commit`:
```bash
#!/bin/bash
# Run code style check on staged files
/code-style modified --auto-fix --severity CRITICAL,HIGH

if [ $? -ne 0 ]; then
    echo "Code style issues found. Please fix before committing."
    exit 1
fi
```

### CI/CD Integration

Add to your CI pipeline:
```yaml
# .github/workflows/code-style.yml
name: Code Style Check
on: [pull_request]

jobs:
  code-style:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Check Code Style
        run: |
          /code-style modified --report-only
          if [ $? -ne 0 ]; then
            echo "::error::Code style violations found"
            exit 1
          fi
```

## Architecture

### Directory Structure
```
agentic_coding_agents/
├── AGENTS.md                           # This file
├── README.md                           # Repository overview
├── LICENSE                             # Apache 2.0 License
│
├── code-style-enforcer/                # Code style enforcement agent
│   ├── README.md                       # Package documentation
│   ├── INSTALL.md                      # Installation guide
│   ├── CHANGELOG.md                    # Version history
│   ├── install.sh                      # Installation script
│   │
│   ├── agents/                         # Agent definitions
│   │   ├── code-style-enforcer.md     # Main code style agent
│   │   └── abbreviation-manager.md    # Abbreviation management agent
│   │
│   ├── commands/                       # Slash command definitions
│   │   ├── code-style.md              # /code-style command
│   │   └── manage-abbreviations.md    # /manage-abbreviations command
│   │
│   └── .claude/                        # Default configuration
│       └── code-style-config.json     # Default settings
│
└── [future-agents]/                    # Additional agents coming soon
```

### Agent Design Pattern

Each agent follows this structure:

1. **Agent Definition** (`agents/*.md`):
   - Defines agent's purpose and capabilities
   - Specifies execution steps
   - Documents output format
   - Includes error handling

2. **Slash Command** (`commands/*.md`):
   - User-facing command interface
   - Invokes the appropriate agent
   - Passes parameters to agent

3. **Configuration** (`.claude/*.json`):
   - Agent-specific settings
   - Team-shared conventions
   - Customization options

## Best Practices

### For Individual Developers

1. **Run Before Committing:**
   - Always run `/code-style modified` before creating commits
   - Review the changes manually
   - Ensure tests pass

2. **Incremental Adoption:**
   - Start with CRITICAL issues only
   - Gradually increase to HIGH severity
   - Eventually maintain MEDIUM level standards

3. **Custom Abbreviations:**
   - Add domain-specific abbreviations as you encounter them
   - Use meaningful, consistent expansions
   - Share with team via config export

### For Teams

1. **Establish Standards Early:**
   - Define abbreviation mappings as a team
   - Commit configuration to repository
   - Document team-specific conventions

2. **Code Review Integration:**
   - Run code style checks before requesting review
   - Include style check results in PR description
   - Use consistent naming across team

3. **Onboarding:**
   - Include agent setup in onboarding docs
   - Share team configuration during setup
   - Provide examples of good style

### For Organizations

1. **Centralized Configuration:**
   - Maintain organization-wide style config
   - Version control configuration changes
   - Publish to internal package registry

2. **Training:**
   - Provide documentation on agents
   - Include examples in style guide
   - Offer workshops on automation tools

3. **Metrics:**
   - Track code style compliance over time
   - Measure reduction in style-related PR comments
   - Monitor agent adoption rates

## Troubleshooting

### Common Issues

**Agent Not Found:**
```bash
# Verify installation
ls -la ~/.claude/commands/
ls -la ~/.claude/agents/

# Reinstall if needed
cd ~/git/agentic_coding_agents/code-style-enforcer
./install.sh
```

**Configuration Not Loading:**
```bash
# Check config file exists
cat ~/.claude/code-style-config.json

# Validate JSON syntax
python3 -m json.tool ~/.claude/code-style-config.json

# Restore from backup if corrupted
cp ~/.claude/code-style-config.json.backup.* ~/.claude/code-style-config.json
```

**Tests Failing After Fixes:**
- Agent automatically reverts changes that break tests
- Check the report for "CAUSES TEST FAILURE" annotations
- These items require manual review
- Ensure tests are up-to-date before running agent

**Permission Denied:**
```bash
# Ensure scripts are executable
chmod +x ~/git/agentic_coding_agents/code-style-enforcer/install.sh

# Check directory permissions
ls -la ~/.claude/
```

### Getting Help

1. **Check Documentation:**
   - Read agent-specific README files
   - Review INSTALL.md for setup issues
   - See CHANGELOG.md for version-specific notes

2. **Debug Mode:**
   ```bash
   # Run with verbose output
   /code-style --verbose --dry-run
   ```

3. **Report Issues:**
   - Open issue at: https://github.com/your-org/agentic_coding_agents/issues
   - Include: OS, Claude version, error messages, config file
   - Provide minimal reproduction steps

## Contributing

### Adding New Agents

1. **Create Agent Directory:**
```bash
mkdir -p new-agent/{agents,commands,.claude}
```

2. **Define Agent:**
Create `agents/new-agent.md` with:
- Mission statement
- Capabilities
- Execution steps
- Output format
- Error handling

3. **Create Slash Command:**
Create `commands/new-agent-command.md` that invokes the agent

4. **Add Documentation:**
- README.md for the agent package
- INSTALL.md for setup instructions
- Update this AGENTS.md file

5. **Submit PR:**
- Follow conventional commit format
- Include tests and examples
- Update version in CHANGELOG.md

### Guidelines

- Keep agents focused on single responsibility
- Provide clear, actionable error messages
- Always create backups before modifying files
- Validate changes automatically
- Document configuration options
- Include usage examples

## Roadmap

### Planned Agents

- **Test Coverage Enforcer:** Ensures minimum test coverage thresholds
- **Documentation Generator:** Auto-generates Javadoc/JSDoc
- **Dependency Auditor:** Checks for outdated/vulnerable dependencies
- **API Contract Validator:** Validates OpenAPI/GraphQL schemas
- **Database Migration Assistant:** Helps create Liquibase changesets
- **Git Workflow Helper:** Automates branch/PR creation with standards
- **Log Message Standardizer:** Enforces consistent logging patterns
- **Performance Profiler:** Identifies performance bottlenecks

### Future Enhancements

- [ ] IntelliJ IDEA plugin integration
- [ ] VS Code extension
- [ ] Web dashboard for metrics
- [ ] Team analytics and reporting
- [ ] Machine learning suggestions
- [ ] Multi-language support (Python, TypeScript, Go)

## Version History

See [CHANGELOG.md](./code-style-enforcer/CHANGELOG.md) for detailed version history.

**Current Version:** 1.0.0

## License

Apache License 2.0 - See [LICENSE](./LICENSE) for details.

## Support

- **Documentation:** [code-style-enforcer/README.md](./code-style-enforcer/README.md)
- **Issues:** https://github.com/your-org/agentic_coding_agents/issues
- **Discussions:** https://github.com/your-org/agentic_coding_agents/discussions

## Acknowledgments

Built with Claude Code by Anthropic.

Special thanks to all contributors and the Parchment engineering team for feedback and testing.

---

**Last Updated:** 2025-10-17
**Maintained By:** @jwm123
