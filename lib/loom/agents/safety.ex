# [TRACE: ARCHITECTURE.md]
defmodule Loom.Agents.Safety do
  @moduledoc "Static analysis / pre-commit safety agent. Phase 2."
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
