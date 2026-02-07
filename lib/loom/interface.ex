# [TRACE: whitepaper.md §2.2, ARCHITECTURE.md]
defmodule Loom.Interface do
  @behaviour Ratatouille.App
  alias Ratatouille.Runtime.Command
  import Ratatouille.View

  def init(_context) do
    %{
      messages: [],
      input: "",
      loading: false,
      agent_pids: agent_pids()
    }
  end

  def update(model, msg) do
    case msg do
      {:event, %{ch: ?q}} ->
        System.halt(0)
        model

      {:event, %{ch: ?\r}} ->
        submit(model)

      {:event, %{ch: ?\n}} ->
        submit(model)

      {:event, %{ch: ?\b}} ->
        %{model | input: String.slice(model.input, 0..-2//1)}

      {:event, %{ch: c}} when is_integer(c) and c >= 32 ->
        %{model | input: model.input <> <<c>>}

      {:llm_done, {:ok, text}} ->
        %{
          model
          | loading: false,
            messages: model.messages ++ [%{role: "assistant", content: text}]
        }

      {:llm_done, {:error, _}} ->
        %{
          model
          | loading: false,
            messages: model.messages ++ [%{role: "assistant", content: "[LLM error]"}]
        }

      _ ->
        model
    end
  end

  defp submit(%{input: "", loading: true} = m), do: m
  defp submit(%{input: ""} = m), do: m

  defp submit(model) do
    prompt = model.input
    user_msg = %{role: "user", content: prompt}
    provider = Application.get_env(:loom, :llm_provider, "ollama")
    fun = fn -> llm_complete(provider, prompt) end
    new_model = %{
      model
      | input: "",
        loading: true,
        messages: model.messages ++ [user_msg]
    }
    {new_model, Command.new(fun, :llm_done)}
  end

  defp llm_complete("claude", prompt), do: Loom.LLM.Claude.complete(prompt)
  defp llm_complete(_, prompt), do: Loom.LLM.Ollama.complete(prompt)

  defp agent_pids do
    [Loom.Agents.Planner, Loom.Agents.Executor, Loom.Agents.Safety, Loom.Agents.Embedding]
    |> Enum.filter(&Process.whereis/1)
    |> Enum.map(&{&1, Process.whereis(&1)})
  end

  def render(model) do
    view bottom_bar: bar(do: label(content: bar_content(model)) end) do
      panel title: "Loom", height: :fill do
        row do
          column size: 8 do
            viewport do
              panel title: "Chat", height: :fill do
                label(content: chat_content(model), wrap: true)
              end
            end
          end
          column size: 4 do
            panel title: "Agents", height: :fill do
              label(content: process_monitor_content(model.agent_pids), wrap: true)
            end
          end
        end
      end
    end
  end

  defp chat_content(model) do
    lines =
      model.messages
      |> Enum.flat_map(fn %{role: r, content: c} -> ["[#{r}]", c, ""] end)
    lines = lines ++ if model.loading, do: ["… thinking …"], else: []
    lines = lines ++ ["---", "> " <> model.input]
    Enum.join(lines, "\n")
  end

  defp process_monitor_content([]), do: "No agents"
  defp process_monitor_content(pids) do
    pids
    |> Enum.map(fn {name, pid} -> "#{inspect(name)}: #{inspect(pid)}" end)
    |> Enum.join("\n")
  end

  defp bar_content(model) do
    status = if model.loading, do: "loading", else: "ready"
    " Loom | #{status} | Enter: send  q: quit "
  end
end
