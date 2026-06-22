import Config

config :estudo_ecto, ecto_repos: [
  EstudoEcto.Humano.Repo
]

config :estudo_ecto, EstudoEcto.Humano.Repo,
  database: "ecto_estudos_dev",
  username: "postgres",
  password: "mysecretpassword",
  hostname: "localhost"
