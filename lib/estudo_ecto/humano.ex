defmodule EstudoEcto.Humano.Schema do
  use Ecto.Schema

  import Ecto.Changeset

  schema "humanos" do
    field(:nome, :string)
    field(:data_nascimento, :date)
    field(:genero, :string)
    field(:idade, :integer)

    timestamps()
  end

  def changeset(humano, attrs) do
    humano
    |>cast(attrs, [:nome, :data_nascimento, :genero, :idade]) #Diz quais campos o usuário pode enviar.
    |>validate_required([:nome, :data_nascimento]) #Diz quais campos são obrigatórios.
  end

end
