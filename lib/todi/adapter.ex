defmodule Todi.Adapter do
  @moduledoc """
  Adapter behavior module for various LLM harneses. Native support for local models via Ollama.

  Requires an HTTP client module (default is Req), and a running model to dispatch request to. 
  """
  alias Todi.Prompt

  @type result() :: String.t()

  @callback prompt(Prompt.t()) :: result()
end
