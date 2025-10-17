# Contributing to Agentic Coding Agents

Thank you for your interest in contributing to the Agentic Coding Agents project! This document provides guidelines and instructions for contributing.

## Code of Conduct

By participating in this project, you agree to maintain a respectful and collaborative environment.

## How to Contribute

### Reporting Issues

- Use the GitHub issue tracker to report bugs or suggest features
- Check if the issue already exists before creating a new one
- Provide detailed information including steps to reproduce bugs
- Include relevant code samples, error messages, and environment details

### Submitting Changes

1. **Fork the Repository**
   ```bash
   git clone https://github.com/jwm123/agentic_coding_agents.git
   cd agentic_coding_agents
   ```

2. **Create a Feature Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make Your Changes**
   - Follow the coding standards outlined below
   - Add tests for new functionality
   - Update documentation as needed

4. **Run Tests and Linting**
   ```bash
   pytest
   black agentic_coding_agents tests
   flake8 agentic_coding_agents tests
   mypy agentic_coding_agents
   ```

5. **Commit Your Changes**
   ```bash
   git add .
   git commit -m "Add feature: brief description"
   ```

6. **Push to Your Fork**
   ```bash
   git push origin feature/your-feature-name
   ```

7. **Create a Pull Request**
   - Go to the original repository
   - Click "New Pull Request"
   - Select your feature branch
   - Provide a clear description of your changes

## Coding Standards

### Python Style Guide

- Follow PEP 8 guidelines
- Use Black for code formatting (line length: 100)
- Use type hints for function signatures
- Write docstrings for all public modules, classes, and functions

### Example Code Structure

```python
"""Module description."""

from typing import List, Optional


def example_function(param1: str, param2: Optional[int] = None) -> List[str]:
    """
    Brief description of the function.

    Args:
        param1: Description of param1
        param2: Description of param2 (optional)

    Returns:
        Description of return value

    Raises:
        ValueError: When invalid parameters are provided
    """
    # Implementation
    pass
```

### Agent Development Guidelines

When creating a new agent:

1. Create a new file in `agentic_coding_agents/agents/`
2. Inherit from a base agent class if one exists
3. Implement required methods with clear documentation
4. Add comprehensive unit tests
5. Include usage examples in docstrings
6. Update `agents/__init__.py` to export your agent

### Command Development Guidelines

When creating a new command:

1. Create a new file in `agentic_coding_agents/commands/`
2. Use clear, descriptive names for commands
3. Provide help text and usage examples
4. Handle errors gracefully with informative messages
5. Add tests covering edge cases
6. Update `commands/__init__.py` to export your command

## Testing Guidelines

- Write unit tests for all new functionality
- Aim for high test coverage (>80%)
- Use descriptive test names that explain what is being tested
- Include both positive and negative test cases
- Mock external dependencies

Example test structure:

```python
"""Tests for example module."""

import pytest
from agentic_coding_agents.agents.example import ExampleAgent


class TestExampleAgent:
    """Tests for ExampleAgent class."""

    def test_initialization(self):
        """Test that agent initializes correctly."""
        agent = ExampleAgent()
        assert agent is not None

    def test_invalid_input(self):
        """Test that agent handles invalid input correctly."""
        agent = ExampleAgent()
        with pytest.raises(ValueError):
            agent.process(None)
```

## Documentation

- Update README.md when adding new features
- Document all public APIs
- Include code examples where appropriate
- Keep documentation up-to-date with code changes

## Versioning

This project follows [Semantic Versioning](https://semver.org/):

- MAJOR version for incompatible API changes
- MINOR version for backward-compatible functionality additions
- PATCH version for backward-compatible bug fixes

## Questions?

If you have questions about contributing, feel free to:

- Open an issue for discussion
- Reach out to the maintainers
- Check existing documentation and issues

## License

By contributing to this project, you agree that your contributions will be licensed under the Apache License 2.0.
