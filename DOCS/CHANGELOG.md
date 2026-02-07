# Changelog

All notable changes to Loom are documented here. Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- Elixir OTP application scaffold (`Loom.Application`).
- Supervision tree: Interface, Session.Supervisor, Agents.Supervisor, Filesystem.Registry (stub).
- Ratatouille-based TUI with minimal render (panel, message list, process monitor placeholder).
- Session.Worker and tool-executor stubs under Session.Supervisor.
- Agent stubs (Planner, Executor, Safety, Embedding) under Agents.Supervisor.
- LLM adapter scaffolding: Ollama and Claude (Req), streaming placeholder.
- `Loom.Tool.Sandbox` stub for process-isolated tool execution.
- DOCS layout: SUMMARY, SCRATCHPAD, SBOM, STYLE_GUIDE, ARCHITECTURE, CHANGELOG, My_Thoughts.
- README, `launch.bat`, `.env.example`.

---

## [0.1.0] — 2025-01-28

### Added

- Initial project creation from whitepaper.
