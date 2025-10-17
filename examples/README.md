# Examples

This directory contains example implementations demonstrating how to use the agentic coding agents framework.

## Available Examples

### example_agent.py

Demonstrates how to create a custom agent by extending the `BaseAgent` class. This example shows:
- Creating a custom agent class
- Implementing the `execute` method
- Using configuration parameters
- Validating input
- Retrieving agent information

Run the example:
```bash
python examples/example_agent.py
```

### example_command.py

Demonstrates how to create a custom command by extending the `BaseCommand` class. This example shows:
- Creating a custom command class
- Implementing the `run` method
- Handling command arguments
- Using keyword arguments for options
- Providing help text

Run the example:
```bash
python examples/example_command.py
```

## Creating Your Own

Use these examples as templates for creating your own agents and commands:

1. Copy an example file as a starting point
2. Rename the class to match your use case
3. Implement the required methods (`execute` for agents, `run` for commands)
4. Add your custom logic
5. Test thoroughly
6. Move to the appropriate package directory (`agents/` or `commands/`)
