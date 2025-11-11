# Manual Playwright Tests Manager

Claude Code commands for managing manual Playwright end-to-end tests.

## Overview

This directory contains Claude Code commands to help manage the manual-playwright-tests repository located at `~/git/manual-playwright-tests`. The commands provide an AI-assisted interface for creating tests, running them, and managing application services.

## Commands

### /create-manual-test

Creates a new test scaffold in the manual-playwright-tests repository.

**Usage:**
```
/create-manual-test
```

The command will prompt for:
- App name
- Feature/bug/ticket ID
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
> App: backend-service
> Ticket: TICKET-123
> Test name: user-creation
> Description: Test user creation workflow
```

### /run-manual-tests

Runs Playwright tests from the manual-playwright-tests repository.

**Usage:**
```
/run-manual-tests
```

The command can run:
- All tests
- Tests for a specific app
- Tests for a specific feature/bug
- A specific test file

**What it does:**
- Checks if application is running
- Executes the appropriate test command
- Reports test results
- Suggests next steps on failures

**Example:**
```
/run-manual-tests
> Run: backend-service/TICKET-123
```

### /manage-api

Manages application services (start, stop, restart) for testing.

**Usage:**
```
/manage-api
```

The command will prompt for:
- Application name
- Action (start/stop/restart)

**What it does:**
- Starts application
- Stops running application
- Restarts application
- Checks health endpoint
- Provides log file location

**Example:**
```
/manage-api
> App: backend-service
> Action: restart
```

## Repository Structure

The commands manage tests in this structure:

```
~/git/manual-playwright-tests/
├── <app-name>/
│   ├── <ticket-id>/
│   │   ├── test-*.ts
│   │   └── README.md
│   └── shared/
├── .scripts/
│   ├── create-test.sh
│   ├── start-app.sh
│   └── run-tests.sh
└── docs/
```

## Integration

These commands integrate with the manual-playwright-tests repository and leverage its automation scripts while providing an AI-assisted interface.

## Prerequisites

- manual-playwright-tests repository set up at ~/git/manual-playwright-tests
- Node.js and Playwright installed
- Applications available at ~/git/<app-name>

## Related

- Main repository: ~/git/manual-playwright-tests
- Repository README: ~/git/manual-playwright-tests/README.md
- Getting Started: ~/git/manual-playwright-tests/docs/GETTING_STARTED.md
