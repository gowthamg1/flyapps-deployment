defmodule Phoenix176656.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      Phoenix176656Web.Telemetry,
      {DNSCluster, query: Application.get_env(:phoenix_176656, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Phoenix176656.PubSub},
      # Start a worker by calling: Phoenix176656.Worker.start_link(arg)
      # {Phoenix176656.Worker, arg},
      # Start to serve requests, typically the last entry
      Phoenix176656Web.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Phoenix176656.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    Phoenix176656Web.Endpoint.config_change(changed, removed)
    :ok
  end
end
