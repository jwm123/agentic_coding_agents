# Manual Playwright Tests Manager - Installation Guide

## Quick Install (Recommended)

### Option 1: Automated Install Script

```bash
# If you have the package locally:
cd manual-playwright-tests-manager
./install.sh
```

Or from the repository root:
```bash
cd agentic_coding_agents/manual-playwright-tests-manager
./install.sh
```

### Option 2: Manual Install

1. **Copy Slash Commands**
   ```bash
   cp .claude/commands/create-manual-test.md ~/.claude/commands/
   cp .claude/commands/manage-api.md ~/.claude/commands/
   cp .claude/commands/run-manual-tests.md ~/.claude/commands/
   ```

2. **Copy Documentation (Optional)**
   ```bash
   cp README.md ~/.claude/MANUAL_PLAYWRIGHT_TESTS_MANAGER_README.md
   ```

3. **Verify Installation**
   ```bash
   ls ~/.claude/commands/create-manual-test.md
   ls ~/.claude/commands/manage-api.md
   ls ~/.claude/commands/run-manual-tests.md
   ```

## Prerequisites

Before using these commands, ensure you have:

1. **manual-playwright-tests Repository**
   ```bash
   # Clone if you don't have it yet
   git clone <repository-url> ~/git/manual-playwright-tests
   cd ~/git/manual-playwright-tests
   npm install
   ```

2. **Node.js and Playwright**
   ```bash
   node --version  # Should be v16 or higher
   ```

3. **Application Repositories**
   - Your applications should be cloned to `~/git/<app-name>`
   - Applications should be runnable for testing

## Quick Start

After installation, you can use these commands in Claude Code:

### Create a New Test

```
/create-manual-test
```

Claude will ask for:
- App name
- Story/Ticket ID
- Test name (optional)
- Description

### Run Tests

```
/run-manual-tests
```

Claude will help you:
- Choose which tests to run
- Check if application is running
- Execute tests and report results

### Manage Applications

```
/manage-api
```

Claude will help you:
- Start applications
- Stop applications
- Restart applications
- Check health status

## Verification

Test the installation:

```bash
# In Claude Code, type:
/create-manual-test

# You should see Claude ask:
"What is the app name?"
```

If you see this prompt, installation was successful! ✅

## Directory Structure

After installation, your setup looks like:

```
~/.claude/
└── commands/
    ├── create-manual-test.md      # Create test scaffolds
    ├── manage-api.md              # Manage applications
    └── run-manual-tests.md        # Run Playwright tests

~/git/manual-playwright-tests/     # Test repository
├── <app-name>/
│   ├── <story-id>/
│   │   ├── test-*.ts
│   │   └── README.md
│   └── shared/
├── .scripts/
│   ├── create-test.sh
│   ├── start-app.sh
│   └── run-tests.sh
└── playwright.config.ts
```

## Troubleshooting

### Command not found
- Make sure files are in `~/.claude/commands/` directory
- Check that command files have `.md` extension
- Restart Claude Code

### Repository not found
```bash
# Verify repository exists
ls ~/git/manual-playwright-tests

# If not, clone it
git clone <repository-url> ~/git/manual-playwright-tests
```

### Application won't start
- Check if application is already running: `pgrep -f "<app-name>"`
- Verify application exists at `~/git/<app-name>`
- Check logs: `/tmp/<app-name>.log`
- Ensure required environment variables are set

### Tests fail to run
```bash
# Verify Playwright is installed
cd ~/git/manual-playwright-tests
npm install

# Check if application is running
curl http://localhost:<port>/<app-name>/health
```

## Uninstall

To remove the commands:

```bash
rm ~/.claude/commands/create-manual-test.md
rm ~/.claude/commands/manage-api.md
rm ~/.claude/commands/run-manual-tests.md
rm ~/.claude/MANUAL_PLAYWRIGHT_TESTS_MANAGER_README.md
```

## Updates

To update to a new version:

1. **Back up any custom changes** (if you modified the commands)
2. **Run the install script again**
   ```bash
   cd manual-playwright-tests-manager
   ./install.sh
   ```
3. **Restart Claude Code** to pick up changes

## Configuration

These commands don't require separate configuration files. They work with:
- Your global `~/.claude/CLAUDE.md` for project preferences
- The `manual-playwright-tests` repository structure
- Your project's repository locations at `~/git/<app-name>`

## Example Workflow

Here's a typical workflow using these commands:

1. **Create a test for a new feature:**
   ```
   /create-manual-test
   > App: user-service
   > Ticket: GOLD-1234
   > Test: user-creation
   > Description: Test user creation endpoint
   ```

2. **Start the application:**
   ```
   /manage-api
   > App: user-service
   > Action: start
   ```

3. **Implement your test** in the generated test file

4. **Run the tests:**
   ```
   /run-manual-tests
   > Tests: user-service/GOLD-1234
   ```

5. **Fix any issues and re-run**

6. **Stop the application when done:**
   ```
   /manage-api
   > App: user-service
   > Action: stop
   ```

## Integration with Project CLAUDE.md

These commands automatically respect your project's CLAUDE.md instructions:

- Test naming conventions
- Branch naming with Jira keys
- Repository locations at `~/git/`
- Manual testing structure as specified

## Support

For issues or questions:

- Check the README.md for usage examples
- Review command files in `~/.claude/commands/`
- Refer to the manual-playwright-tests repository documentation
- Check Claude Code documentation for general command help

## System Requirements

- **Claude Code**: Latest version
- **Node.js**: v16 or higher
- **Git**: For version control
- **Playwright**: Installed in manual-playwright-tests repository
- **Applications**: Located at `~/git/<app-name>`

## What Gets Installed

```
~/.claude/
├── commands/
│   ├── create-manual-test.md       # Test creation command
│   ├── manage-api.md               # Application management command
│   └── run-manual-tests.md         # Test execution command
└── MANUAL_PLAYWRIGHT_TESTS_MANAGER_README.md  # Documentation
```

## Next Steps

1. **Set up manual-playwright-tests repository** (if not already done)
2. **Try creating a test**: `/create-manual-test`
3. **Review the generated files**
4. **Start an application**: `/manage-api`
5. **Run your tests**: `/run-manual-tests`
6. **Share these commands with your team!**

## Related Documentation

- Main repository: `~/git/manual-playwright-tests/README.md`
- Getting started: `~/git/manual-playwright-tests/docs/GETTING_STARTED.md`
- Scripts documentation: `~/git/manual-playwright-tests/.scripts/README.md`

---

**Happy testing with Playwright!** 🎭✨
