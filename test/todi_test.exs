defmodule TodiTest do
  use ExUnit.Case

  describe "prompt/1" do
  end

  def setup do
    Application.put_env(:todi, :backend, TodiTest.Ollama)
  end
end
