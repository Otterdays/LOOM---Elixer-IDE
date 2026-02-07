# [TRACE: ARCHITECTURE.md]
defmodule Loom.Filesystem.Registry do
  @moduledoc """
  ETS-backed file cache for O(1) lookups. Phase 2: vector search / RAG.
  """
  use GenServer

  @table :loom_filesystem_registry

  def start_link(opts \\ []) do
    GenServer.start_link(__MODULE__, opts, name: __MODULE__)
  end

  def get(path), do: GenServer.call(__MODULE__, {:get, path})
  def put(path, data), do: GenServer.cast(__MODULE__, {:put, path, data})

  @impl true
  def init(_opts) do
    t = :ets.new(@table, [:named_table, :set, :public, read_concurrency: true])
    {:ok, %{table: t}}
  end

  @impl true
  def handle_call({:get, path}, _from, state) do
    reply = case :ets.lookup(state.table, path) do
      [] -> nil
      [{^path, data}] -> data
    end
    {:reply, reply, state}
  end

  @impl true
  def handle_cast({:put, path, data}, state) do
    :ets.insert(state.table, {path, data})
    {:noreply, state}
  end
end
