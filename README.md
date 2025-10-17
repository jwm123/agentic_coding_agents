# Agentic Coding Agents

A base repository for packages of agentic coding agents and commands. This repository provides a structured framework for developing, organizing, and deploying AI-powered coding agents and command-line utilities.

## Overview

This repository serves as a foundation for building intelligent coding agents that can assist with various software development tasks. The structure is designed to be modular and extensible, allowing for easy addition of new agents and commands.

## Repository Structure

```
agentic_coding_agents/
├── agentic_coding_agents/    # Main package directory
│   ├── agents/               # AI-powered coding agents
│   │   ├── __init__.py
│   │   └── base.py          # BaseAgent abstract class
│   ├── commands/             # Command-line utilities
│   │   ├── __init__.py
│   │   └── base.py          # BaseCommand abstract class
│   └── __init__.py
├── examples/                 # Example implementations
│   ├── example_agent.py     # Example custom agent
│   ├── example_command.py   # Example custom command
│   └── README.md            # Examples documentation
├── tests/                    # Test suite
│   ├── agents/              # Agent tests
│   └── commands/            # Command tests
├── .gitignore               # Git ignore patterns
├── pyproject.toml           # Project configuration and dependencies
├── requirements.txt         # Production dependencies
├── README.md               # This file
├── LICENSE                 # Apache 2.0 License
└── CONTRIBUTING.md         # Contribution guidelines
```

## Getting Started

### Installation

Install the package in development mode:

```bash
pip install -e .
```

Or install with development dependencies:

```bash
pip install -e ".[dev]"
```

### Development Setup

1. Clone the repository:
   ```bash
   git clone https://github.com/jwm123/agentic_coding_agents.git
   cd agentic_coding_agents
   ```

2. Create a virtual environment:
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

3. Install dependencies:
   ```bash
   pip install -e ".[dev]"
   ```

### Running Tests

```bash
pytest
```

### Code Quality

Format code with Black:
```bash
black agentic_coding_agents tests
```

Run linting with flake8:
```bash
flake8 agentic_coding_agents tests
```

Run type checking with mypy:
```bash
mypy agentic_coding_agents
```

## Adding New Agents

To add a new agent:

1. Create a new Python file in `agentic_coding_agents/agents/`
2. Implement your agent class by extending `BaseAgent`
3. Add appropriate tests in `tests/agents/`
4. Update the `agents/__init__.py` to export your agent
5. Document your agent in this README

See `examples/example_agent.py` for a complete example.

## Adding New Commands

To add a new command:

1. Create a new Python file in `agentic_coding_agents/commands/`
2. Implement your command class by extending `BaseCommand`
3. Add appropriate tests in `tests/commands/`
4. Update the `commands/__init__.py` to export your command
5. Document your command in this README

See `examples/example_command.py` for a complete example.

## Examples

The `examples/` directory contains working examples that demonstrate how to use the framework:

- **example_agent.py**: Shows how to create a custom agent (CodeReviewAgent)
- **example_command.py**: Shows how to create a custom command (FormatCommand)

Run the examples:

```bash
python examples/example_agent.py
python examples/example_command.py
```

For more details, see [examples/README.md](examples/README.md).

## Contributing

Please read [CONTRIBUTING.md](CONTRIBUTING.md) for details on our code of conduct and the process for submitting pull requests.

## License

This project is licensed under the Apache License 2.0 - see the [LICENSE](LICENSE) file for details.

## Versioning

We use [SemVer](http://semver.org/) for versioning. For the versions available, see the tags on this repository.

## Acknowledgments

* Contributors and maintainers
* The open-source community