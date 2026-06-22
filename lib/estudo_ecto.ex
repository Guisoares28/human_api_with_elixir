defmodule EstudoEcto do
  alias EstudoEcto.Humano.Service

  def cadastrar_humano() do
    nome = IO.gets("Informe o nome: ")

    data_nascimento = IO.gets("Informe a data de nascimento (Ano-Mes-dia):  ")

    data_map = %{"nome" => String.trim(nome), "data_nascimento" => String.trim(data_nascimento)}

    case Service.cadastrar_usuario(data_map) do
      {:ok, _} -> IO.puts("Humano cadastrado com sucesso.")

      {:error, _error} -> IO.puts("Erro ao cadastrar Humano")

    end




  end

end
