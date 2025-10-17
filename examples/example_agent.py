"""Example demonstrating how to create a custom agent."""

from typing import Any

from agentic_coding_agents.agents import BaseAgent


class CodeReviewAgent(BaseAgent):
    """
    Example agent that performs code reviews.

    This is a simple example showing how to extend the BaseAgent class.
    """

    def execute(self, task: str, **kwargs: Any) -> str:
        """
        Execute a code review task.

        Args:
            task: The code or file path to review
            **kwargs: Additional parameters (e.g., 'style_guide', 'severity')

        Returns:
            A code review report as a string
        """
        if not self.validate_input(task):
            raise ValueError("Task cannot be empty")

        # Example implementation - in practice, this would use AI/ML
        style_guide = kwargs.get("style_guide", "PEP 8")
        return f"Code review completed using {style_guide}:\n{task[:100]}..."


def main() -> None:
    """Demonstrate usage of the CodeReviewAgent."""
    # Create an agent with configuration
    agent = CodeReviewAgent(config={"model": "gpt-4", "temperature": 0.7})

    # Execute a review task
    code_sample = """
def hello_world():
    print('Hello, World!')
"""
    result = agent.execute(code_sample, style_guide="PEP 8")
    print(result)

    # Get agent information
    info = agent.get_info()
    print(f"\nAgent: {info['name']}")
    print(f"Config: {info['config']}")


if __name__ == "__main__":
    main()
