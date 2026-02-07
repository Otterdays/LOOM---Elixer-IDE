# My_Thoughts — Decisions & Rationale

## 2025-01-28

### Stack

- **Elixir + OTP:** Whitepaper mandate. BEAM gives process isolation, supervision, and distribution.
- **Ratatouille:** Declarative TUI, Elm-style init/update/render. Fits streaming UX.
- **Req:** Simple HTTP client for LLM APIs. No extra OpenAI-specific lib for Phase 1 to avoid coupling.

### Phase 1 Scope

- TUI shell, basic keybindings (vim/emacs modes later), single layout.
- LLM: Ollama (local) + Claude (API) adapters, both via Req. Streaming via `send(pid, {:token, chunk})` → TUI update.
- Supervision: Session + Agents supervisors as in whitepaper; Registry is ETS stub.
- Sandbox: `Loom.Tool.Sandbox` stub with `Process.flag(:trap_exit, true)` and low-priority placeholder. Full Port-based execution later.

### Elixir Not Installed

- Project is fully scaffolded. User runs `mix deps.get`, `mix compile`, `mix run --no-halt` once Elixir is installed. Documented in README and SUMMARY.

### DOCS

- Follow user rules: SCRATCHPAD, SUMMARY, SBOM, STYLE_GUIDE, ARCHITECTURE, CHANGELOG, My_Thoughts, debugs/. No redundant README in DOCS.

---

*[TRACE: My_Thoughts.md]*
