"""Base class for commands."""

from abc import ABC, abstractmethod
from typing import Any, Dict, List, Optional


class BaseCommand(ABC):
    """
    Abstract base class for all commands.

    This class defines the interface that all commands must implement.
    Commands are typically CLI utilities or operations that can be executed.
    """

    def __init__(self, name: str, description: str) -> None:
        """
        Initialize the command.

        Args:
            name: The name of the command
            description: A brief description of what the command does
        """
        self.name = name
        self.description = description

    @abstractmethod
    def run(self, args: Optional[List[str]] = None, **kwargs: Any) -> Any:
        """
        Execute the command.

        Args:
            args: Optional list of command-line arguments
            **kwargs: Additional keyword arguments

        Returns:
            The result of the command execution

        Raises:
            NotImplementedError: This method must be implemented by subclasses
        """
        raise NotImplementedError("Commands must implement the run method")

    def get_help(self) -> str:
        """
        Get help text for the command.

        Returns:
            Help text describing the command usage
        """
        return f"{self.name}: {self.description}"

    def get_info(self) -> Dict[str, Any]:
        """
        Get information about the command.

        Returns:
            Dictionary containing command metadata
        """
        return {
            "name": self.name,
            "description": self.description,
        }
