"""Base class for agentic coding agents."""

from abc import ABC, abstractmethod
from typing import Any, Dict, Optional


class BaseAgent(ABC):
    """
    Abstract base class for all coding agents.

    This class defines the interface that all agents must implement.
    Agents are responsible for performing specific coding tasks using AI.
    """

    def __init__(self, config: Optional[Dict[str, Any]] = None) -> None:
        """
        Initialize the agent with optional configuration.

        Args:
            config: Optional configuration dictionary for the agent
        """
        self.config = config or {}

    @abstractmethod
    def execute(self, task: str, **kwargs: Any) -> Any:
        """
        Execute the agent's primary task.

        Args:
            task: The task description or input
            **kwargs: Additional parameters specific to the agent

        Returns:
            The result of the agent's execution

        Raises:
            NotImplementedError: This method must be implemented by subclasses
        """
        raise NotImplementedError("Agents must implement the execute method")

    def validate_input(self, task: str) -> bool:
        """
        Validate the input task before execution.

        Args:
            task: The task to validate

        Returns:
            True if the task is valid, False otherwise
        """
        return bool(task and task.strip())

    def get_info(self) -> Dict[str, Any]:
        """
        Get information about the agent.

        Returns:
            Dictionary containing agent metadata
        """
        return {
            "name": self.__class__.__name__,
            "config": self.config,
        }
