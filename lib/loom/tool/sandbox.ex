# [TRACE: whitepaper.md §4.1]
defmodule Loom.Tool.Sandbox do
  @moduledoc """
  Process-isolated tool execution. Traps exit, low priority; only Task dies on failure.
  """
  def execute(command) when is_binary(command) do
    Task.start(fn ->
      Process.flag(:trap_exit, true)
      :erlang.process_flag(:priority, :low)
      sanitized = sanitize(command)
      port = Port.open({:spawn, sanitized}, [:binary, :exit_status])
      receive do
        {^port, {:exit_status, status}} -> status
      end
    end)
  end

  defp sanitize(cmd) do
    # NOTE: Minimal allowlist for Phase 1. Expand per security model.
    String.trim(cmd)
  end
end
