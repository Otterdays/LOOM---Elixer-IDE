# [TRACE: STYLE_GUIDE.md]
import Config

config :loom,
  llm_provider: System.get_env("LOOM_LLM_PROVIDER", "ollama"),
  ollama_base_url: System.get_env("LOOM_OLLAMA_URL", "http://localhost:11434"),
  ollama_model: System.get_env("LOOM_OLLAMA_MODEL", "llama3.2"),
  claude_api_key: System.get_env("ANTHROPIC_API_KEY"),
  claude_model: System.get_env("LOOM_CLAUDE_MODEL", "claude-3-5-sonnet-20241022")

if config_env() == :dev do
  config :logger, :console, format: "[$level] $message\n"
end
