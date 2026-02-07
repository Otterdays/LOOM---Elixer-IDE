# SBOM — Software Bill of Materials

## Direct Dependencies

| Package | Version | Purpose | Audit |
|---------|---------|---------|--------|
| ratatouille | ~> 0.5.1 | Declarative TUI (termbox) | MIT |
| req | ~> 0.5.0 | HTTP client (LLM APIs) | Apache-2.0 |
| jason | ~> 1.0 | JSON encode/decode | Apache-2.0 |

## Transitive (from ratatouille)

| Package | Version | Purpose |
|---------|---------|---------|
| ex_termbox | ~> 1.0 | Termbox bindings |
| asciichart | ~> 1.0 | Charts |

## Transitive (from req)

| Package | Version | Purpose |
|---------|---------|---------|
| finch | ~> 0.17 | HTTP connection pool |
| mime | ~> 2.0 | MIME types |

## Updates

- **2025-01-28**: Initial SBOM. Added ratatouille, req, jason.

---

*Update on every package install/remove.*
