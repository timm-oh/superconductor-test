defmodule SuperconductorTest.Repo do
  use Ecto.Repo,
    otp_app: :superconductor_test,
    adapter: Ecto.Adapters.Postgres
end
