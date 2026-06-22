defmodule Humano.Repo.Migrations.CreateHumanos do
  use Ecto.Migration

  def change do
    create table(:humanos) do #ecto já cria uma chave primaria
      add :nome, :string, null: false
      add :data_nascimento, :date, null: true
      add :genero, :string, null: true
      add :idade, :integer, null: true

      timestamps() #cria automaticamente os campos inserted_at e update_at
    end

    create unique_index(:humanos, [:id]) #Evita criação de humanos duplicados.
  end
end
