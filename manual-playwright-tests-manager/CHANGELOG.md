# Changelog

All notable changes to the Manual Playwright Tests Manager will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-11-11

### Added
- Initial release of Manual Playwright Tests Manager
- `/create-manual-test` command for creating new Playwright test scaffolds
- `/manage-api` command for managing application services (start/stop/restart)
- `/run-manual-tests` command for running Playwright tests
- Installation script (`install.sh`) for automated setup
- Comprehensive documentation (README.md, INSTALL.md)
- Integration with manual-playwright-tests repository structure
- Support for multi-app test organization
- Health check monitoring for applications
- Automated test directory structure creation

### Features
- **Test Creation**: Create test scaffolds with proper directory structure
- **Application Management**: Start, stop, and restart applications for testing
- **Test Execution**: Run tests with various scopes (all, app, story, specific)
- **Health Monitoring**: Check application health endpoints
- **Log Management**: Access application logs for debugging
- **AI-Assisted**: Interactive prompts for all commands

### Documentation
- Installation guide with automated and manual options
- Usage examples for all commands
- Troubleshooting section
- Integration guidelines with project CLAUDE.md
- Example workflow documentation

## [Unreleased]

### Planned
- Support for test debugging mode
- Enhanced error reporting with suggestions
- Test result history tracking
- Integration with CI/CD pipelines
- Support for parallel test execution
- Test coverage reporting
- Custom test templates
- Multi-environment testing support

---

[1.0.0]: https://github.com/your-org/agentic-coding-agents/releases/tag/v1.0.0
