# [TRACE: STYLE_GUIDE.md] — secrets via env; .env optionally loaded elsewhere
import Config

if System.get_env("LOOM_OLLAMA_URL") do
  config :loom, ollama_base_url: System.get_env("LOOM_OLLAMA_URL")
end

if System.get_env("ANTHROPIC_API_KEY") do
  config :loom, claude_api_key: System.get_env("ANTHROPIC_API_KEY")
end
