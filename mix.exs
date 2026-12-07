defmodule BotArmyLibraryIntelligence.MixProject do
  use Mix.Project

  def project do
    [
      app: :bot_army_library_intelligence,
      version: "0.1.0",
      elixir: "~> 1.14",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  # No child spec, no supervision tree, no release: this is a library. The
  # modules here are pure functions over an injectable connection, so the bots
  # that use them own the processes (see bot_army_claude_bridge).
  def application do
    [extra_applications: [:logger, :jason]]
  end

  defp deps do
    [
      {:bot_army_library_runtime, path: "../bot_army_library_runtime", override: true},
      {:gnat, "~> 1.2"},
      {:jason, "~> 1.4"},

      # Dev/Test
      {:ex_doc, "~> 0.30", only: :dev, runtime: false},
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:dialyxir, "~> 1.4", only: [:dev, :test], runtime: false}
    ]
  end
end
