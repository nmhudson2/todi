defmodule TodiTest do
  use ExUnit.Case
  doctest Todi

  test "greets the world" do
    assert Todi.hello() == :world
  end
end
