defmodule EstudoEcto do
  alias EstudoEcto.Humano.Service
  alias EstudoEcto.RequestContext
  alias EstudoEcto.Cache

  def cadastrar_humano() do
    nome = IO.gets("Informe o nome: ")
    data_nascimento = IO.gets("Informe a data de nascimento (Ano-Mes-dia):  ")

    {:ok, genero} = RequestContext.descobrir_genero(nome)

    Cache.cadastrar_nome_genero_ets(nome, genero)

    humano = %{
      "nome" => String.trim(nome),
      "data_nascimento" => String.trim(data_nascimento),
      "genero" => genero
    }

    case Service.cadastrar_usuario(humano) do
      {:ok, humano} ->
        IO.puts("Humano cadastrado com sucesso")
        IO.inspect(humano)
    end

  end
end
