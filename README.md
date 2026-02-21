# mcccc

Minecraft Java 1.21.11 server Docker setup.

## Requirements

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)

## Quick Start

```bash
docker compose up -d
```

This will build the Docker image, download the Minecraft Java 1.21.11 server jar, and start the server on port `25565`.

## Configuration

Edit [`server.properties`](server.properties) to change server settings before building. See the [Minecraft Wiki](https://minecraft.wiki/w/Server.properties) for full documentation on available options.

### Memory

The server is configured with 1 GB minimum and 2 GB maximum heap. To change this, update the `JAVA_OPTS` environment variable in [`docker-compose.yml`](docker-compose.yml).

## Commands

| Command | Description |
|---|---|
| `docker compose up -d` | Start the server in the background |
| `docker compose down` | Stop the server |
| `docker compose logs -f` | Follow server logs |
| `docker attach minecraft-server` | Attach to the server console (detach with `Ctrl+P Ctrl+Q`) |
| `docker compose build` | Rebuild the image |

## Data

World data and logs are stored in named Docker volumes (`world` and `logs`). To find their location on disk:

```bash
docker volume inspect mcccc_world
docker volume inspect mcccc_logs
```
