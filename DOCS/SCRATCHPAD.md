# SCRATCHPAD

**Active tasks:** Phase 1 complete. User to run mix in their terminal.

**Blockers:** `ex_termbox` compile fails on Windows: **nmake not found**. User needs Visual Studio Build Tools + "Desktop development with C++", then run `mix compile` from **Developer Command Prompt for VS**.

**Last 5 actions:**
1. User ran launch.bat; mix deps.get OK, mix compile failed (ex_termbox / nmake).
2. Added README prerequisites + troubleshooting: VS Build Tools, Developer Command Prompt.
3. Scaffolded Loom Elixir app (mix.exs, config, lib), DOCS, README, launch.bat, .env.example.
4. Implemented supervision tree, Interface (Ratatouille TUI), Session/Agents, LLM Ollama/Claude, Tool.Sandbox, Filesystem.Registry.
5. Troubleshooting: Windows CA cert, nmake/ex_termbox, Ollama, Claude.

**Next:** User installs VS Build Tools ("Desktop development with C++"), opens **Developer Command Prompt for VS**, `cd` to project, runs `mix deps.compile ex_termbox --force`, `mix compile`, then `mix run --no-halt`. Then iterate on TUI keybindings, LLM streaming.

---

*Compact when ~500 lines. Never delete.*
