# Loom

**A concurrent, fault-tolerant AI coding interface for the BEAM VM.**

Terminal-based AI assistant built in Elixir. Process-isolated tools, supervised agents, Ratatouille TUI. See [whitepaper.md](whitepaper.md) and `DOCS/`.

## Prerequisites

- **Elixir** 1.14+ and **Erlang/OTP** 25+
- After installing, use a **new terminal** so `mix` and `elixir` are on your PATH.
- **Windows:** [Visual Studio Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/) with **“Desktop development with C++”** (or “C++ build tools”). Ratatouille’s `ex_termbox` needs `nmake` and a C compiler to build. Install the workload, then run `mix compile` from **“Developer Command Prompt for VS”** or a terminal where the VS environment is loaded.

## Setup

```bash
cd c:\Users\home\Desktop\Codium
mix deps.get
mix compile
```

## Run

```bash
mix run --no-halt
```

Or use **`launch.bat`** (installs deps, runs the app, then pauses).

## Configuration

- **LLM**: `LOOM_LLM_PROVIDER` = `ollama` (default) or `claude`
- **Ollama**: `LOOM_OLLAMA_URL` (default `http://localhost:11434`), `LOOM_OLLAMA_MODEL` (default `llama3.2`)
- **Claude**: `ANTHROPIC_API_KEY`, `LOOM_CLAUDE_MODEL` (optional)

Copy `.env.example` to `.env` and adjust; keep `.env` out of version control.

## TUI

- **Enter**: send message to LLM
- **q**: quit

## Project layout

- `lib/loom/` — Application, Interface (TUI), Session, Agents, LLM adapters, Tool.Sandbox, Filesystem.Registry
- `config/` — app config
- `DOCS/` — SUMMARY, SCRATCHPAD, SBOM, ARCHITECTURE, etc.

## Troubleshooting

- **`"nmake" not found` / `ex_termbox` won’t compile on Windows**  
  Install [Visual Studio Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/) and the **“Desktop development with C++”** workload. Then run `mix deps.compile ex_termbox --force` and `mix compile` from **“Developer Command Prompt for VS”** (Start → Visual Studio 2022 → Developer Command Prompt). That prompt has `nmake` and `cl` on PATH.

- **`mix deps.get` fails with `pubkey_os_cacerts` / `internal_error` on Windows**  
  Run `mix deps.get` and `mix compile` in a **normal terminal** (outside Cursor) where Elixir/Mix are on your PATH. The Cursor integrated terminal can use a different environment. If it still fails, try updating Erlang/OTP or checking your Windows CA cert store.

- **Ollama not responding**  
  Ensure [Ollama](https://ollama.ai) is running (`ollama serve`) and `ollama pull llama3.2` (or your `LOOM_OLLAMA_MODEL`). Default URL: `http://localhost:11434`.

- **Claude "no API key"**  
  Set `ANTHROPIC_API_KEY` and `LOOM_LLM_PROVIDER=claude`.

---

*Loom: Weave smarter.*
