defmodule Webhoox.Webhook.Hook0 do
  @moduledoc """
  A Hook0 webhook event.
  """

  @type t :: %__MODULE__{body: term()}

  defstruct [:body]
end
