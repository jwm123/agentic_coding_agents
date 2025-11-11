# Manual Playwright Tests Manager

Claude Code commands for managing manual Playwright end-to-end tests.

## Overview

This directory contains Claude Code commands to help manage the manual-playwright-tests repository located at `~/git/manual-playwright-tests`. The commands provide an AI-assisted interface for creating tests, running them, and managing API services.

## Commands

### /create-manual-test

Creates a new test scaffold in the manual-playwright-tests repository.

**Usage:**
```
/create-manual-test
```

The command will prompt for:
- API name
- Story/ticket ID
- Test name (optional)
- Brief description

**What it does:**
- Creates test directory structure
- Generates test file with template
- Creates/updates README.md
- Adds files to git
- Provides next steps

**Example:**
```
/create-manual-test
> API: user-directory-api
> Story: GOLD-1234
> Test name: user-creation
> Description: Test user creation with secondary emails
```

### /run-manual-tests

Runs Playwright tests from the manual-playwright-tests repository.

**Usage:**
```
/run-manual-tests
```

The command can run:
- All tests
- Tests for a specific API
- Tests for a specific story
- A specific test file

**What it does:**
- Checks if API is running
- Executes the appropriate test command
- Reports test results
- Suggests next steps on failures

**Example:**
```
/run-manual-tests
> Run: user-directory-api/GOLD-3860
```

### /manage-api

Manages API services (start, stop, restart) for testing.

**Usage:**
```
/manage-api
```

The command will prompt for:
- API name
- Action (start/stop/restart)

**What it does:**
- Starts API with dev profile
- Stops running API
- Restarts API
- Checks health endpoint
- Provides log file location

**Example:**
```
/manage-api
> API: user-directory-api
> Action: restart
```

## Repository Structure

The commands manage tests in this structure:

```
~/git/manual-playwright-tests/
├── <api-name>/
│   ├── <story-id>/
│   │   ├── test-*.ts
│   │   └── README.md
│   └── shared/
├── .scripts/
│   ├── create-test.sh
│   ├── start-api.sh
│   └── run-tests.sh
└── docs/
```

## Integration

These commands integrate with the manual-playwright-tests repository and leverage its automation scripts while providing an AI-assisted interface.

## Prerequisites

- manual-playwright-tests repository set up at ~/git/manual-playwright-tests
- Node.js and Playwright installed
- APIs available at ~/git/<api-name>

## Related

- Main repository: ~/git/manual-playwright-tests
- Repository README: ~/git/manual-playwright-tests/README.md
- Getting Started: ~/git/manual-playwright-tests/docs/GETTING_STARTED.md
