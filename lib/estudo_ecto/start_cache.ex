defmodule EstudoEcto.Cache do
  use GenServer

  @table :tb_humano

  def start_link(_) do
    GenServer.start_link(__MODULE__, :ok, name: __MODULE__)
  end

  def init(:ok) do
    :ets.new(@table, [:named_table, :public, :set])
    {:ok, %{}}
  end

  def cadastrar_nome_genero_ets(nome, genero) do

    case :ets.lookup(:tb_humano, nome) do

      [{_, _}] ->
        :exists

      [] ->
        :ets.insert(:tb_humano, {nome, genero})
        :inserted
    end
  end
end
