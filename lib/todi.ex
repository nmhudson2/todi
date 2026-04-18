defmodule Todi do
  @moduledoc """
  Todi module.

  Todi is an AI driven implementation of a TODO comment.
  If your're unable to implement a feature, just add a Todi.todo("implement auth here"), 
  and let the AI model of your choice fill in the blanks.

  ## Examples

  defmodule MyModule do
    require Todi

  Todi.todo("do a hello world function called "hello_world")
  end

    iex> MyModule.hello_world()
    "Hello World" *Note: this is not guranteed due to the nondeterministic nature of LLMs*

  """

  @doc """
  """

  alias Todi.Prompt

  @adapter Application.compile_env(:todi, :adatper, Todi.Adapters.Ollama)

  @type prompt() :: Prompt.t()
  @type result() :: any()

  Application.ensure_all_started(:req)

  @spec todo(prompt :: prompt()) :: result()
  defmacro todo(prompt) do
    quote do
      unquote(@adapter.prompt(prompt))
    end
  end
end
