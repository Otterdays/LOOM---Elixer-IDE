# [TRACE: ARCHITECTURE.md]
defmodule Loom.Agents.Supervisor do
  @moduledoc """
  Supervises Planner, Executor, Safety, Embedding agents.
  Concurrency via Task.async/await (Phase 2).
  """
  use Supervisor

  def start_link(opts \\ []) do
    Supervisor.start_link(__MODULE__, opts, name: __MODULE__)
  end

  @impl true
  def init(_opts) do
    children = [
      {Loom.Agents.Planner, []},
      {Loom.Agents.Executor, []},
      {Loom.Agents.Safety, []},
      {Loom.Agents.Embedding, []}
    ]
    Supervisor.init(children, strategy: :one_for_one)
  end
end
