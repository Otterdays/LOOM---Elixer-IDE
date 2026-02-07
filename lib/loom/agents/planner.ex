# [TRACE: ARCHITECTURE.md]
defmodule Loom.Agents.Planner do
  @moduledoc "High-level strategy agent. Phase 2: LLM-backed planning."
  use GenServer

  def start_link(opts \\ []) do
    GenServer.start_link(__MODULE__, opts, name: __MODULE__)
  end

  @impl true
  def init(_opts), do: {:ok, %{}}
  @impl true
  def handle_call(_req, _from, state), do: {:reply, :ok, state}
  @impl true
  def handle_cast(_msg, state), do: {:noreply, state}
end
