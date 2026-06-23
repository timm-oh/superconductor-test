FROM elixir:1.17-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      build-essential \
      ca-certificates \
      curl \
      git \
      inotify-tools && \
    rm -rf /var/lib/apt/lists/*

RUN mix local.hex --force && mix local.rebar --force

WORKDIR /app

EXPOSE 4000

CMD ["sh", "-c", "mix setup && mix phx.server"]
