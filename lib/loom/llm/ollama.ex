# [TRACE: whitepaper.md Phase 1]
defmodule Loom.LLM.Ollama do
  @moduledoc "Ollama adapter. Returns {:ok, text} or {:error, reason}. Use with Command in TUI."
  require Logger

  def complete(prompt) do
    base = Application.get_env(:loom, :ollama_base_url, "http://localhost:11434")
    model = Application.get_env(:loom, :ollama_model, "llama3.2")
    url = "#{base}/api/generate"
    body = %{model: model, prompt: prompt, stream: false}

    case Req.post(url, json: body, receive_timeout: 120_000) do
      {:ok, %{status: 200, body: %{"response" => text}}} when is_binary(text) ->
        {:ok, text}
      {:ok, %{status: s, body: b}} ->
        Logger.warning("Ollama unexpected: #{s} #{inspect(b)}")
        {:error, :unexpected_response}
      {:error, reason} ->
        Logger.warning("Ollama error: #{inspect(reason)}")
        {:error, reason}
    end
  end
end
