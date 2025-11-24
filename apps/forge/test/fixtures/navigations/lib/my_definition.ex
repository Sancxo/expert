defmodule MyDefinition do
  import HeexHelpers

  @type result :: String.t()

  defstruct [:field, another_field: nil]

  defmacro __using__(_opts) do
    quote do
      import MyDefinition

      def hello_func_in_using() do
        "Hello, world!"
      end
    end
  end

  @spec greet(String.t()) :: result
  def greet(name) do
    "Hello, #{name}!"
  end

  @spec button(map()) :: binary()
  def button(assigns) do
    ~H"""
    <button>
      #{render_slot(assigns.inner_block)}
    </button>
    """
  end

  defp render_slot(slot) when is_binary(slot), do: slot
  defp render_slot(_), do: ""

  defmacro print_hello do
    quote do
      IO.puts("Hello, world!")
    end
  end
end
