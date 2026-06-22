defmodule EstudoEcto.Humano.Repo do
  use Ecto.Repo,
    otp_app: :estudo_ecto,
    adapter: Ecto.Adapters.Postgres
end
