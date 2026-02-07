# [TRACE: ARCHITECTURE.md]
defmodule Loom.Session.Worker do
  @moduledoc """
  User context and conversation history. Agents propose changes via messages;
  apply transactionally. Immutable snapshot for UI.
  """
  use GenServer

  def start_link(opts \\ []) do
    GenServer.start_link(__MODULE__, opts, [])
  end

  def append_message(pid, role, content) do
    GenServer.cast(pid, {:append_message, role, content})
  end

  def get_messages(pid), do: GenServer.call(pid, :get_messages)

  @impl true
  def init(_opts) do
    state = %{messages: []}
    {:ok, state}
  end

  @impl true
  def handle_cast({:append_message, role, content}, state) do
    msg = %{role: role, content: content}
    {:noreply, %{state | messages: state.messages ++ [msg]}}
  end

  @impl true
  def handle_call(:get_messages, _from, state) do
    {:reply, state.messages, state}
  end
end
