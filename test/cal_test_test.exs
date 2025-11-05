defmodule CalTestTest do
  use ExUnit.Case
  doctest CalTest

  test "greets the world" do
    assert CalTest.hello() == :world
  end
end
