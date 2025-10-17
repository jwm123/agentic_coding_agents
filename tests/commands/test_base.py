"""Tests for the BaseCommand class."""

from typing import Any, List, Optional

import pytest

from agentic_coding_agents.commands.base import BaseCommand


class ConcreteCommand(BaseCommand):
    """A concrete implementation of BaseCommand for testing."""

    def run(self, args: Optional[List[str]] = None, **kwargs: Any) -> str:
        """Run the command."""
        args = args or []
        return f"Command {self.name} executed with args: {args}"


class TestBaseCommand:
    """Tests for the BaseCommand class."""

    def test_initialization(self) -> None:
        """Test that command initializes correctly."""
        command = ConcreteCommand("test-cmd", "Test command description")
        assert command.name == "test-cmd"
        assert command.description == "Test command description"

    def test_run_without_args(self) -> None:
        """Test running command without arguments."""
        command = ConcreteCommand("test-cmd", "Test command")
        result = command.run()
        assert "executed with args: []" in result

    def test_run_with_args(self) -> None:
        """Test running command with arguments."""
        command = ConcreteCommand("test-cmd", "Test command")
        result = command.run(args=["arg1", "arg2"])
        assert "executed with args: ['arg1', 'arg2']" in result

    def test_get_help(self) -> None:
        """Test get_help returns correct help text."""
        command = ConcreteCommand("test-cmd", "Test command description")
        help_text = command.get_help()
        assert "test-cmd" in help_text
        assert "Test command description" in help_text

    def test_get_info(self) -> None:
        """Test get_info returns correct information."""
        command = ConcreteCommand("test-cmd", "Test command description")
        info = command.get_info()
        assert info["name"] == "test-cmd"
        assert info["description"] == "Test command description"

    def test_abstract_method_enforcement(self) -> None:
        """Test that BaseCommand cannot be instantiated directly."""
        with pytest.raises(TypeError):
            BaseCommand("test", "test")  # type: ignore
