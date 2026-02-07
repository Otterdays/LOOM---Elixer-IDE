# [TRACE: ARCHITECTURE.md]
defmodule Loom.MixProject do
  use Mix.Project

  @version "0.1.0"
  @source_url "https://github.com/loom-codex/loom"

  def project do
    [
      app: :loom,
      version: @version,
      elixir: "~> 1.14",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      name: "Loom",
      description: "A concurrent, fault-tolerant AI coding interface for the BEAM VM.",
      source_url: @source_url,
      docs: [main: "readme", extras: ["README.md"]]
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {Loom.Application, []}
    ]
  end

  defp deps do
    [
      {:ratatouille, "~> 0.5.1"},
      {:req, "~> 0.5.0"},
      {:jason, "~> 1.0"}
    ]
  end
end
