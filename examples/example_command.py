"""Example demonstrating how to create a custom command."""

from typing import Any, List, Optional

from agentic_coding_agents.commands import BaseCommand


class FormatCommand(BaseCommand):
    """
    Example command that formats code files.

    This is a simple example showing how to extend the BaseCommand class.
    """

    def __init__(self) -> None:
        """Initialize the format command."""
        super().__init__(
            name="format",
            description="Format code files according to style guidelines",
        )

    def run(self, args: Optional[List[str]] = None, **kwargs: Any) -> str:
        """
        Run the format command.

        Args:
            args: List of file paths to format
            **kwargs: Additional options (e.g., 'style', 'in_place')

        Returns:
            Status message indicating the result
        """
        args = args or []
        if not args:
            return "Error: No files specified"

        style = kwargs.get("style", "black")
        in_place = kwargs.get("in_place", False)

        # Example implementation - in practice, this would actually format
        action = "Formatted" if in_place else "Would format"
        files_str = ", ".join(args)
        return f"{action} {len(args)} file(s) using {style}: {files_str}"


def main() -> None:
    """Demonstrate usage of the FormatCommand."""
    command = FormatCommand()

    # Show command help
    print(command.get_help())
    print()

    # Run with file arguments
    result = command.run(args=["file1.py", "file2.py"], style="black", in_place=True)
    print(result)

    # Get command information
    info = command.get_info()
    print(f"\nCommand: {info['name']}")
    print(f"Description: {info['description']}")


if __name__ == "__main__":
    main()
