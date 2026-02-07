# [TRACE: whitepaper.md Phase 1]
defmodule Loom.LLM.Claude do
  @moduledoc "Claude (Anthropic) adapter. Returns {:ok, text} or {:error, reason}. Use with Command."
  require Logger

  @base "https://api.anthropic.com/v1/messages"

  def complete(prompt) do
    key = Application.get_env(:loom, :claude_api_key)
    model = Application.get_env(:loom, :claude_model, "claude-3-5-sonnet-20241022")

    if key in [nil, ""] do
      Logger.warning("Claude: ANTHROPIC_API_KEY not set")
      return {:error, :no_api_key}
    end

    body = %{
      model: model,
      max_tokens: 1024,
      messages: [%{role: "user", content: prompt}]
    }

    headers = [
      {"x-api-key", key},
      {"anthropic-version", "2023-06-01"},
      {"content-type", "application/json"}
    ]

    case Req.post(@base, json: body, headers: headers, receive_timeout: 120_000) do
      {:ok, %{status: 200, body: %{"content" => [%{"text" => text} | _]}}} when is_binary(text) ->
        {:ok, text}
      {:ok, %{status: 200, body: %{"content" => []}}} ->
        {:ok, ""}
      {:ok, %{status: s, body: b}} ->
        Logger.warning("Claude unexpected: #{s} #{inspect(b)}")
        {:error, :unexpected_response}
      {:error, reason} ->
        Logger.warning("Claude error: #{inspect(reason)}")
        {:error, reason}
    end
  end
end
