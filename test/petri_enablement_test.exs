defmodule PetriEnablementTest do
  use ExUnit.Case
  doctest PetriEnablement

  test "enablement with edges representation initial marking" do
    edges = [
      [:p0, :a],
      [:a, :p1],
      [:a, :p2]
    ]

    marking = MapSet.new([:p0])

    result = PetriEnablement.enablement(edges, marking)

    assert result == MapSet.new([:a])
  end

  test "enablement with edges representation after firing" do
    edges = [
      [:p0, :a],
      [:a, :p1],
      [:a, :p2]
    ]

    m0 = MapSet.new([:p0])
    m1 = PetriEnablement.fire(edges, :a, m0)

    result = PetriEnablement.enablement(edges, m1)

    assert result == MapSet.new([])
  end

  test "enablement with map representation initial marking" do
    net = %{
      a: [:p0]
    }

    marking = MapSet.new([:p0])

    result = PetriEnablement.enablement_map(net, marking)

    assert result == MapSet.new([:a])
  end

  test "enablement with map representation after firing" do
    net = %{
      a: [:p0]
    }

    marking = MapSet.new([])

    result = PetriEnablement.enablement_map(net, marking)

    assert result == MapSet.new([])
  end
end
