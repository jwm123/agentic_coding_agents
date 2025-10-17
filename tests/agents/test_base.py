"""Tests for the BaseAgent class."""

from typing import Any

import pytest

from agentic_coding_agents.agents.base import BaseAgent


class ConcreteAgent(BaseAgent):
    """A concrete implementation of BaseAgent for testing."""

    def execute(self, task: str, **kwargs: Any) -> str:
        """Execute the agent's task."""
        return f"Executed: {task}"


class TestBaseAgent:
    """Tests for the BaseAgent class."""

    def test_initialization_without_config(self) -> None:
        """Test that agent initializes correctly without config."""
        agent = ConcreteAgent()
        assert agent is not None
        assert agent.config == {}

    def test_initialization_with_config(self) -> None:
        """Test that agent initializes correctly with config."""
        config = {"key": "value"}
        agent = ConcreteAgent(config=config)
        assert agent.config == config

    def test_execute(self) -> None:
        """Test that execute method works correctly."""
        agent = ConcreteAgent()
        result = agent.execute("test task")
        assert result == "Executed: test task"

    def test_validate_input_with_valid_task(self) -> None:
        """Test validate_input with a valid task."""
        agent = ConcreteAgent()
        assert agent.validate_input("valid task") is True

    def test_validate_input_with_empty_task(self) -> None:
        """Test validate_input with an empty task."""
        agent = ConcreteAgent()
        assert agent.validate_input("") is False
        assert agent.validate_input("   ") is False

    def test_get_info(self) -> None:
        """Test get_info returns correct information."""
        config = {"key": "value"}
        agent = ConcreteAgent(config=config)
        info = agent.get_info()
        assert info["name"] == "ConcreteAgent"
        assert info["config"] == config

    def test_abstract_method_enforcement(self) -> None:
        """Test that BaseAgent cannot be instantiated directly."""
        with pytest.raises(TypeError):
            BaseAgent()  # type: ignore
