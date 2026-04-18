defmodule Todi.Adapters.Ollama do
  @moduledoc """
  Ollama adapter. Defaults to Req as the HTTP client. 
  """
  @behaviour Todi.Adapter
  @http_client Application.compile_env(:todi, :http_client, Req)
  @api_url Application.compile_env(:todi, :base_url, "http://localhost:11434/api/chat")
  @model Application.compile_env(:todi, :model, "gemma4:e2b")

  @impl true
  def prompt(prompt, http_client \\ @http_client) do
    http_client |> dbg

    http_client.post(@api_url,
      json: %{
        "model" => @model,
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
        |> String.replace("\\", "")
        |> Code.string_to_quoted()

      {:error, _} ->
        ""
    end
  end
end
