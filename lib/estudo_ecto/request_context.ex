defmodule EstudoEcto.RequestContext do

  def descobrir_genero(nome) do

    api_token = Application.get_env(:estudo_ecto, :api_key)

    url = "https://api.genderize.io"

    case Req.get(url, params: %{name: nome, apikey: api_token}) do

      {:ok, response} ->
        {:ok, response.body["gender"]}

      {:error, _} ->
        :error
    end
  end


end
