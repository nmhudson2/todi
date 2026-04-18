defmodule Todi.Adapter do
  @moduledoc """
  Adapter behavior module for various LLM harneses. Native support for local models via Ollama.
  """

  alias Todi.Prompt

  @type result() :: String.t()

  @callback prompt(Prompt.t()) :: result()
end
