defmodule Todi.MixProject do
  use Mix.Project

  def project do
    [
      app: :todi,
      version: "0.1.0",
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :test,
      deps: deps(),
      config_path: "config/config.exs"
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:req, "~> 0.5.17"},
      {:plug, "~> 1.19.1"},
      {:credo, "~> 1.7.18"}
    ]
  end
end
