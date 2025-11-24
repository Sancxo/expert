defmodule HeexHelpers do
  @doc false
  defmacro sigil_H({:<<>>, _meta, [binary]}, _opts) do
    to_string(binary)
  end
end
