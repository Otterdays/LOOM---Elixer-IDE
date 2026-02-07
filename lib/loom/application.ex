# [TRACE: ARCHITECTURE.md]
defmodule Loom.Application do
  use Application

  def start(_type, _args) do
    children = [
      {Loom.Filesystem.Registry, []},
      {Loom.Session.Supervisor, []},
      {Loom.Bootstrap, []},
      {Loom.Agents.Supervisor, []},
      {Ratatouille.Runtime.Supervisor, runtime: [app: Loom.Interface]}
    ]

    opts = [strategy: :one_for_one, name: Loom.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
