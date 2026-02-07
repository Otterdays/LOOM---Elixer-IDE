# Loom — Project Summary

## Status

| Item | Status |
|------|--------|
| **Phase** | 1 — Foundation |
| **Stack** | Elixir 1.14+, OTP, Ratatouille TUI, Req (HTTP) |
| **Last Updated** | 2025-01-28 |

## Overview

**Loom** is a terminal-based AI coding assistant on the BEAM VM. It provides process-isolated tool execution, supervised agents, and a Ratatouille TUI. See [whitepaper.md](../whitepaper.md) for full spec.

## Quick Links

- [SCRATCHPAD](SCRATCHPAD.md) — Active tasks, blockers, last actions
- [ARCHITECTURE](ARCHITECTURE.md) — System structure, supervision tree
- [SBOM](SBOM.md) — Dependencies and security
- [STYLE_GUIDE](STYLE_GUIDE.md) — Conventions, trace tags
- [CHANGELOG](CHANGELOG.md) — Version history

## Current Focus

- Phase 1: Core TUI, LLM integration (Claude/Ollama), process supervision and crash recovery.

## Prerequisites

- Elixir 1.14+ and Erlang/OTP 25+
- `mix deps.get && mix compile`

## Run

```bash
mix run --no-halt
```

---

*[TRACE: SUMMARY.md]*
