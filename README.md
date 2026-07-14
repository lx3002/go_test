# Go Channel

Go websocket chat server with browser UI, media uploads, private rooms, DMs, and an Expo mobile client.

## Run With Docker

Start the chat server and Postgres:

```powershell
docker compose up --build
```

Open the browser client at:

```text
http://localhost:8080
```

The compose stack includes:

- `chat`: the Go HTTP and websocket server
- `postgres`: message persistence for the chat server
- `chat_uploads`: persisted image and video uploads
- `chat_pgdata`: persisted Postgres data

To override defaults, create a Docker env file from the example and pass it to compose:

```powershell
Copy-Item .env.docker.example .env.docker
docker compose --env-file .env.docker up --build
```

Common settings:

```text
CHAT_PORT=8080
JWT_SECRET=replace-this-for-shared-dev
ALLOW_ANY_ORIGIN=1
POSTGRES_USER=gochat
POSTGRES_PASSWORD=gochat
POSTGRES_DB=gochat
```

Use another host port if `8080` is busy:

```powershell
$env:CHAT_PORT = "8090"
docker compose up --build
```

Stop containers:

```powershell
docker compose down
```

Reset containers, database data, and uploads:

```powershell
docker compose down -v
```

## Mobile Client

The Expo client works best from the host machine so your phone can reach the LAN URL directly:

```powershell
cd mobile
npm.cmd install
npm.cmd run start
```

In the mobile app, set the server URL to your computer's LAN address, for example:

```text
http://192.168.1.20:8080
```

If you changed `CHAT_PORT`, use that port in the mobile server URL.
