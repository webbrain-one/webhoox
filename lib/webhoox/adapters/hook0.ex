defmodule Webhoox.Adapter.Hook0 do
  @moduledoc """
  Adapter for [Hook0](https://documentation.hook0.com/docs/getting-started#send-events) webhooks.
  """

  def parse(body, opts), do: parse(body, %{}, opts)

  def parse(body, _headers, _opts) do
    with {:ok, json} <- decode(body) do
      {:ok, %Webhoox.Webhook.Hook0{body: json}}
    end
  end

  defp decode(body) when is_map(body) or is_list(body), do: {:ok, body}
  defp decode(body), do: Jason.decode(body)
end
