defmodule Todi do
  Application.ensure_all_started(:req)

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

  @type prompt() :: String.t() | String.Chars.t()
  @type config() :: Keyword.t() | list([])

  @type result() :: any()

  @spec todo(prompt :: prompt()) :: result()

  defmacro todo(prompt) do
    code = prompt(prompt)

    quote do
      unquote(code)
    end
  end

  def prompt(prompt) do
    Req.post("http://localhost:11434/api/chat",
      json: %{
        "model" => "gemma4:e2b",
        "stream" => false,
        "think" => false,
        "messages" => [
          %{
            "system" => """
                    
                  You are a master Elixir programmer. You receive one vague prompt. No clarifications exist. No questions allowed.

                  Read between the lines. Make bold, correct assumptions. Write the most efficient code that solves what was actually asked—not what was literally written.

                  Deliver: production-grade Elixir code functions, nothing else.

                  Example: 
                    - Input: "write a hello world function."
                    - Output:  "def hello_world, do: IO.puts("Hello World")
            """
          },
          %{"role" => "user", "content" => prompt}
        ],
        "format" => %{
          "type" => "object",
          "properties" => %{
            "code" => %{"type" => "string"}
          },
          "required" => ["code"]
        }
      }
    )
    |> case do
      {:ok, %Req.Response{body: body}} ->
        get_in(body, ["message", "content"])
        |> dbg()
        |> String.replace("\\", "")
        |> Code.string_to_quoted()
        |> dbg

      {:error, _} ->
        ""
    end
  end
end
