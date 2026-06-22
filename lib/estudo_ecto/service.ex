defmodule EstudoEcto.Humano.Service do
  alias EstudoEcto.Humano.Repo
  alias EstudoEcto.Humano.Schema

  def cadastrar_usuario(attrs \\ %{}) do
    %Schema{}
    |>Schema.changeset(attrs)
    |>Repo.insert()
  end


end
