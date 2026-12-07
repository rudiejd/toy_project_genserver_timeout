defmodule Project do
  @moduledoc """
  Documentation for `Project`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> Project.hello()
      :world

  """
  def start_link(_) do
    Server.get_state()

    Supervisor.start_link(
      [],
      strategy: :rest_for_one
    )
  end

  def child_spec(opts) do
    %{
      id: __MODULE__,
      start: {__MODULE__, :start_link, [opts]},
      type: :supervisor
    }
  end
end
