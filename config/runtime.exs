import Config

{:ok, content} = Dotenvy.source(".env")

config :estudo_ecto, api_key: content["API_KEY"]
