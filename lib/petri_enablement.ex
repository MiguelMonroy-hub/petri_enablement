defmodule PetriEnablement do

  # lugares de entrada de una transición
  def preset(edges, t) do
    edges
    |> Enum.filter(fn [_, tr] -> tr == t end)
    |> Enum.map(fn [p, _] -> p end)
    |> MapSet.new()
  end

  # lugares de salida
  def postset(edges, t) do
    edges
    |> Enum.filter(fn [tr, _] -> tr == t end)
    |> Enum.map(fn [_, p] -> p end)
    |> MapSet.new()
  end

  # verifica si una transición está habilitada
  def is_enabled(edges, t, marking) do
    preset(edges, t)
    |> MapSet.subset?(marking)
  end

  # dispara una transición
  def fire(edges, t, marking) do
    if is_enabled(edges, t, marking) do
      marking
      |> MapSet.difference(preset(edges, t))
      |> MapSet.union(postset(edges, t))
    else
      marking
    end
  end

  # ----------------------------
  # REPRESENTACIÓN 1 (lista edges)
  # ----------------------------

  def enablement(edges, marking) do
    edges
    |> Enum.map(fn [_, t] -> t end)
    |> Enum.uniq()
    |> Enum.filter(fn t -> is_enabled(edges, t, marking) end)
    |> MapSet.new()
  end

  # ----------------------------
  # REPRESENTACIÓN 2 (mapa)
  # ----------------------------

  def enablement_map(net, marking) do
    net
    |> Map.keys()
    |> Enum.filter(fn t ->
      inputs = Map.get(net, t)
      MapSet.subset?(MapSet.new(inputs), marking)
    end)
    |> MapSet.new()
  end

end
