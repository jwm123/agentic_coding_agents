# CLAUDE.md

This file provides guidance to Claude Code when working with code in this repository.

## Repository Overview

This is a monorepo for **Agentic Coding Agents** - a collection of intelligent coding assistants designed to work with Claude Code. The repository contains agent definitions, slash commands, and supporting documentation to automate software development tasks.

## Project Structure

```
agentic_coding_agents/
├── AGENTS.md                           # Comprehensive agent documentation
├── CLAUDE.md                           # This file - Claude Code instructions
├── README.md                           # Repository overview
├── LICENSE                             # Apache 2.0 License
│
├── .claude/                            # Project-level Claude configuration
│   └── commands/                       # Project-specific slash commands
│       └── agents.md                   # /agents command definition
│
└── code-style-enforcer/                # Code style enforcement agent package
    ├── README.md                       # Package documentation
    ├── INSTALL.md                      # Installation guide
    ├── CHANGELOG.md                    # Version history
    ├── DISTRIBUTION_GUIDE.md           # Distribution instructions
    ├── ABBREVIATION_MANAGEMENT.md      # Abbreviation management docs
    ├── install.sh                      # Installation script
    │
    ├── agents/                         # Agent behavior definitions
    │   ├── code-style-enforcer.md     # Main code style agent logic
    │   └── abbreviation-manager.md    # Abbreviation manager logic
    │
    ├── commands/                       # Slash command definitions
    │   ├── code-style.md              # /code-style command
    │   └── manage-abbreviations.md    # /manage-abbreviations command
    │
    └── .claude/                        # Default configuration templates
        └── code-style-config.json     # Default agent settings
```

## Agent Architecture

### Agent Components

Each agent consists of three main components:

1. **Agent Definition** (`agents/*.md`)
   - Defines agent behavior, capabilities, and execution steps
   - Contains the agent's "brain" - how it thinks and operates
   - Includes error handling and validation logic
   - Specifies output formats and user interaction patterns

2. **Slash Command** (`commands/*.md`)
   - User-facing interface to invoke the agent
   - Defines command syntax and parameters
   - Maps user input to agent execution
   - Should be concise and focused on invocation

3. **Configuration** (`.claude/*.json`)
   - Agent settings and customization
   - Team-shared conventions
   - Default values and templates

### Design Principles

When working with agents in this repository:

1. **Single Responsibility**: Each agent should focus on one specific task
2. **Declarative Definitions**: Agents are defined in markdown, not code
3. **User Confirmation**: Always confirm before making changes
4. **Safety First**: Create backups, validate changes, provide rollback
5. **Clear Communication**: Use structured output with clear formatting
6. **Documentation**: Every agent must be fully documented

## Development Guidelines

### Adding a New Agent

When creating a new agent package:

```bash
# 1. Create agent directory structure
mkdir -p new-agent/{agents,commands,.claude}

# 2. Create agent definition
# File: new-agent/agents/new-agent.md
# Contents:
#   - Mission statement
#   - Capabilities
#   - Execution steps
#   - Error handling
#   - Examples

# 3. Create slash command
# File: new-agent/commands/new-agent-cmd.md
# Contents:
#   - Command invocation
#   - Parameter handling
#   - Agent activation

# 4. Create configuration template
# File: new-agent/.claude/config.json
# Contents:
#   - Default settings
#   - Customization options

# 5. Create documentation
# Files: README.md, INSTALL.md, CHANGELOG.md

# 6. Update AGENTS.md with new agent info

# 7. Update repository README.md
```

### Agent Definition Template

When writing an agent definition (`agents/*.md`):

```markdown
# Agent Name

You are [brief description of agent role].

## Your Mission

[Detailed description of what the agent does]

## Capabilities

1. [Capability 1]
2. [Capability 2]
3. [Capability 3]

## Execution Steps

### Step 1: [Step Name]
[Detailed instructions for step 1]

### Step 2: [Step Name]
[Detailed instructions for step 2]

### Step 3: [Step Name]
[Detailed instructions for step 3]

## User Interaction Patterns

[How to interact with users]

## Error Handling

[How to handle errors and edge cases]

## Output Format

[Examples of expected output]

## Examples

[Concrete usage examples]

## Success Criteria

[How to know if the agent succeeded]
```

### Slash Command Template

When writing a slash command (`commands/*.md`):

```markdown
# Command Name

[Brief description of what this command does]

## Usage

```
/command-name [arguments]
```

## Parameters

- `arg1`: [Description]
- `arg2`: [Description] (optional)

## Behavior

When invoked, this command will:
1. [Action 1]
2. [Action 2]
3. [Action 3]

## Examples

```
/command-name example-arg
```

[Expected output or behavior]
```

### Updating AGENTS.md

When adding a new agent, update AGENTS.md with:

1. Add to "Available Agents" section
2. Include:
   - Agent name and command
   - Purpose statement
   - Key capabilities
   - When to use
   - Quick examples
   - Link to detailed documentation

### Version Management

- Use semantic versioning (MAJOR.MINOR.PATCH)
- Update CHANGELOG.md with every change
- Tag releases: `git tag -a v1.0.0 -m "Release version 1.0.0"`
- Document breaking changes clearly

## Code Style and Formatting

### Markdown Formatting

- Use ATX-style headers (`#` not underlines)
- Use fenced code blocks with language tags
- Keep lines under 120 characters when practical
- Use tables for structured data
- Include emoji for visual clarity: ✅ ❌ ⚠️ 💡 📊 🤝

### File Naming Conventions

- Agent definitions: `kebab-case.md` (e.g., `code-style-enforcer.md`)
- Commands: Match agent name (e.g., `code-style.md`)
- Config files: `kebab-case.json` (e.g., `code-style-config.json`)
- Documentation: `UPPERCASE.md` (e.g., `README.md`, `INSTALL.md`)

### Documentation Standards

Every agent package must include:

- **README.md**: Overview, quick start, examples
- **INSTALL.md**: Detailed installation instructions
- **CHANGELOG.md**: Version history
- **Agent definition**: Complete behavior specification
- **Command definition**: User-facing command interface
- **Configuration template**: Default settings

## Testing Agents

### Manual Testing

Before committing new agents:

1. **Dry Run**: Test agent with `--dry-run` flag if available
2. **Small Scope**: Test on small subset of files first
3. **Verify Output**: Check that output matches expected format
4. **Error Cases**: Test error handling with invalid inputs
5. **Edge Cases**: Test boundary conditions
6. **Documentation**: Verify all examples in docs work correctly

### Integration Testing

1. Install agent locally: `./install.sh`
2. Test slash command: `/command-name --help`
3. Run agent on test data
4. Verify configuration loading
5. Test with different parameter combinations

## Installation Script Guidelines

When creating `install.sh` scripts:

```bash
#!/bin/bash

# 1. Check prerequisites
# 2. Create necessary directories
# 3. Copy/link files to ~/.claude/
# 4. Set permissions
# 5. Validate installation
# 6. Print success message with next steps
```

Requirements:
- Must be idempotent (safe to run multiple times)
- Must backup existing files before overwriting
- Must validate success and report errors clearly
- Must provide clear next steps after installation

## Git Workflow

### Branch Naming

Use conventional branch names:
- `feat/agent-name` - New agent
- `fix/agent-name` - Bug fix
- `docs/agent-name` - Documentation update
- `refactor/agent-name` - Code refactoring

### Commit Messages

Follow conventional commits:
```
type(scope): brief description

Detailed description if needed

- Bullet points for multiple changes
- Keep scope to agent name or component
```

Types:
- `feat`: New feature or agent
- `fix`: Bug fix
- `docs`: Documentation only
- `refactor`: Code restructuring
- `test`: Testing improvements
- `chore`: Maintenance tasks

Examples:
```
feat(code-style): add support for Python formatting

fix(abbreviations): handle duplicate keys correctly

docs(agents): update installation instructions
```

### Pull Requests

PR titles should match commit format:
```
feat(agent-name): Add new capability ✨
```

PR description should include:
- Summary of changes
- Motivation/context
- Testing performed
- Documentation updates
- Breaking changes (if any)

Add flair to PR names as per user preferences.

## Common Tasks

### Update an Existing Agent

```bash
# 1. Read current agent definition
# 2. Make changes to agents/*.md
# 3. Update CHANGELOG.md
# 4. Update version if needed
# 5. Test changes
# 6. Update AGENTS.md if capabilities changed
# 7. Commit with appropriate message
```

### Create Agent Documentation

```bash
# 1. Write README.md (overview, quick start)
# 2. Write INSTALL.md (installation steps)
# 3. Write CHANGELOG.md (version 1.0.0 initial release)
# 4. Add section to AGENTS.md
# 5. Update repository README.md
# 6. Include examples in all docs
```

### Distribute an Agent

Follow instructions in `DISTRIBUTION_GUIDE.md`:
1. Prepare package structure
2. Test installation script
3. Create distribution archive
4. Write distribution documentation
5. Tag release
6. Publish to distribution channel

## Integration with User Preferences

This repository should respect user's global CLAUDE.md preferences:

- **Test naming**: Apply to any test generation in agents
- **Branch naming**: Use Jira issue keys when applicable
- **Commit format**: Use conventional commits
- **Code style**: Apply Parchment Google Style to any Java code
- **PR creation**: Always create draft PRs with proper reviewers

## Important Reminders

1. **Read Existing Docs**: Before adding agents, review existing ones for patterns
2. **Test Thoroughly**: Always test agents before committing
3. **Document Everything**: If it's not documented, it doesn't exist
4. **Backward Compatibility**: Maintain compatibility when updating agents
5. **User Confirmation**: Never make destructive changes without user approval
6. **Safety First**: Always create backups before modifications
7. **Clear Communication**: Use structured output with emoji and formatting
8. **Version Control**: Update CHANGELOG.md with every change

## Agent Development Checklist

Before submitting a new agent:

- [ ] Agent definition complete with all sections
- [ ] Slash command definition created
- [ ] Configuration template provided
- [ ] README.md written
- [ ] INSTALL.md written
- [ ] CHANGELOG.md initialized
- [ ] Installation script created and tested
- [ ] Agent added to AGENTS.md
- [ ] Repository README.md updated
- [ ] Manual testing completed
- [ ] Examples verified
- [ ] Error handling tested
- [ ] Documentation reviewed

## Repository Maintenance

### Regular Tasks

- Review and update agent definitions as Claude Code evolves
- Keep AGENTS.md in sync with available agents
- Update version numbers and CHANGELOG.md
- Test agents with latest Claude Code version
- Respond to issues and feature requests
- Maintain clear documentation

### File Organization

Keep the repository organized:
- One directory per agent package
- Consistent structure across packages
- Clear separation of concerns
- Well-documented configuration
- Comprehensive examples

## Getting Help

When working on this repository:

1. **Read AGENTS.md** for comprehensive documentation
2. **Check existing agents** for patterns and examples
3. **Review INSTALL.md** for installation guidance
4. **Read CHANGELOG.md** for version history
5. **Examine code-style-enforcer** as reference implementation

## Success Metrics

A well-designed agent should:
- Save developers time on repetitive tasks
- Provide clear, actionable output
- Handle errors gracefully
- Be easy to install and configure
- Work reliably across different projects
- Be well-documented and maintainable

---

**Remember**: These agents are tools to help developers be more productive. Always prioritize user experience, safety, and clear communication.
- Always use conventional commits
- Always use a branch and PR when contributing to this project