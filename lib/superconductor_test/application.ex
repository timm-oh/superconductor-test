defmodule SuperconductorTest.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      SuperconductorTestWeb.Telemetry,
      SuperconductorTest.Repo,
      {DNSCluster, query: Application.get_env(:superconductor_test, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: SuperconductorTest.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: SuperconductorTest.Finch},
      # Start a worker by calling: SuperconductorTest.Worker.start_link(arg)
      # {SuperconductorTest.Worker, arg},
      # Start to serve requests, typically the last entry
      SuperconductorTestWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: SuperconductorTest.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    SuperconductorTestWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
