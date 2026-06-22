defmodule EstudoEctoTest do
  use ExUnit.Case
  doctest EstudoEcto

  test "greets the world" do
    assert EstudoEcto.hello() == :world
  end
end
