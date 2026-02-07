# [TRACE: ARCHITECTURE.md]
defmodule Loom.Bootstrap do
  @moduledoc "Starts Session.Worker under Session.Supervisor on app boot."
  use GenServer

  def start_link(opts \\ []) do
    GenServer.start_link(__MODULE__, opts, name: __MODULE__)
  end

  @impl true
  def init(_opts) do
    spec = {Loom.Session.Worker, []}
    case DynamicSupervisor.start_child(Loom.Session.Supervisor, spec) do
      {:ok, _pid} -> {:ok, %{}}
      {:error, {:already_started, _}} -> {:ok, %{}}
      err -> {:stop, err}
    end
  end
end
