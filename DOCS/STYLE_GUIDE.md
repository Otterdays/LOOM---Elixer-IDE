# STYLE_GUIDE — Loom Conventions

## General

- **Naming:** `snake_case` for modules, functions, variables (Elixir).
- **Line length:** ≤ 100 chars. Break with pipeline or multi-line.
- **Function size:** ≤ 50 lines. Extract helpers as needed.
- **File size:** ≤ 400 lines. Split into submodules.

## Trace Tags

Link code to docs:

```elixir
# [TRACE: ARCHITECTURE.md]
```

## Comments

- **WHY** only, not WHAT. Prefer types and clear names.
- Prefixes: `TODO:`, `FIXME:`, `NOTE:`.

## Secrets

- Never in code. Use `Application.get_env(:loom, :api_key)` or `System.get_env/1`.
- `.env` via `config/runtime.exs` if desired; keep `.env` gitignored.

## Project-specific

- OTP: one GenServer per agent / tool executor; supervision for isolation.
- TUI: pure `update/2`; side effects in dedicated processes.

---

*[TRACE: STYLE_GUIDE.md]*
