defmodule Todi.Prompt do
  @type t() :: __MODULE__ | String.t()

  defstruct func_name: :string, arity: :integer, args: [], context: :string
end
