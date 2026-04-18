defmodule TodiTest.Adapters.OllamaTest do
  alias Todi.Adapters.Ollama
  use ExUnit.Case

  describe "prompt/2" do
    test "prompt is string" do
      assert "hello_world" =~
               Ollama.prompt("Return a function that calls hello world!")
    end
  end
end
