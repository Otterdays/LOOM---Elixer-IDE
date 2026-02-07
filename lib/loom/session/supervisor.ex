# [TRACE: ARCHITECTURE.md]
defmodule Loom.Session.Supervisor do
  @moduledoc """
  DynamicSupervisor for Session workers and short-lived tool executors.
  Tool crash → only that process dies; session and TUI persist.
  """
  def child_spec(opts \\ []) do
    opts =
      opts
      |> Keyword.put_new(:strategy, :one_for_one)
      |> Keyword.put_new(:name, __MODULE__)

    %{
      id: __MODULE__,
      start: {DynamicSupervisor, :start_link, [opts]},
      type: :supervisor
    }
  end
end
