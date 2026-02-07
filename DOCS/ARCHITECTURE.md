# ARCHITECTURE — Loom System Structure

## Supervision Tree

```
Loom.Application
├── Loom.Interface (Ratatouille TUI)
├── Loom.Session.Supervisor (DynamicSupervisor)
│   ├── Loom.Session.Worker (user context / history)
│   └── Tool executors (short-lived workers)
├── Loom.Agents.Supervisor
│   ├── Planner Agent
│   ├── Executor Agent
│   ├── Safety Agent
│   └── Embedding Agent
└── Loom.Filesystem.Registry (ETS-backed file cache)
```

## Components

| Component | Role |
|-----------|------|
| **Interface** | Ratatouille TUI; render loop, keybindings, streaming display. |
| **Session.Supervisor** | Spawns session workers and tool executors. Tool crash → only that process dies. |
| **Session.Worker** | Conversation history, immutable snapshot. Agents propose via messages; apply transactionally. |
| **Agents.Supervisor** | Planner, Executor, Safety, Embedding. Run under `Task.async/await` for concurrency. |
| **Filesystem.Registry** | ETS file cache; O(1) lookups. |

## Data Flow

1. User input → Interface → Session.Worker.
2. Session forwards to Planner/Executor; LLM calls via Req.
3. Tokens stream (e.g. PubSub or direct `send`) → Interface `update({:token, chunk}, model)`.
4. Tools run in isolated processes; results sent back to Session.

## Mermaid

```mermaid
flowchart TB
  subgraph App
    Interface[TUI]
    SessionSup[Session.Supervisor]
    AgentsSup[Agents.Supervisor]
    Registry[Filesystem.Registry]
  end
  subgraph Session
    Worker[Session.Worker]
    Tools[Tool Executors]
  end
  subgraph Agents
    Planner[Planner]
    Executor[Executor]
    Safety[Safety]
    Embedding[Embedding]
  end
  Interface --> Worker
  Worker --> Planner
  Worker --> Executor
  Planner --> Registry
  Executor --> Tools
```

---

*[TRACE: ARCHITECTURE.md] — See whitepaper §2.*
