<img src="assets/manaserver.png" width="96" alt="Mana Server">

# Mana Server

Manage your library from a PC or tablet. Browse series by cover, set private folder permissions, import books through Connections and pair devices for reading and sync. This repository contains the [headless Linux edition of Mana Server](https://www.manareader.com/server/). The [Windows edition](https://www.manareader.com/windows/) shares a window with Mana Reader.

## Quick start

Use Docker Compose on Linux AMD64 or ARM64. On a fresh installation, this downloads [Mana Server](https://github.com/ManaReader/ManaServer/pkgs/container/manaserver) and the required [Ollama](https://docs.ollama.com/docker) service. The server starts with an empty library. Existing users should [preserve their data volume](docs/headless-linux.md#upgrade-an-existing-library).

```sh
mkdir manaserver && cd manaserver && mkdir books &&
  curl -fsSL https://raw.githubusercontent.com/ManaReader/ManaServer/main/compose.pull.yaml -o compose.yaml &&
  docker compose up -d --pull always --wait manaserver ollama
```

Request a one-time console code on the Docker host.

```sh
docker compose exec manaserver /manaserver login
```

Open **https://127.0.0.1:49737** on that host. Compare the certificate fingerprint with the terminal output before entering the code.

## Connect your library and devices

- [Open the console on a tablet or another PC](docs/headless-linux.md#use-a-pc-or-tablet-on-the-lan). Use a trusted local network and keep the ports off the public internet.
- [Set up private folders and pair readers](docs/headless-linux.md#pair-mana-reader). Mounted originals are read-only.
- [Check Ollama](docs/headless-linux.md#ollama). It stores its models in a separate volume. The installation keeps its API internal and downloads no models.
- [Build from source](docs/headless-linux.md#build-from-source) or [upgrade an existing installation](docs/headless-linux.md#upgrade-an-existing-library).

## Releases

The [release workflow](https://github.com/ManaReader/ManaServer/actions/workflows/publish-manaserver.yml) tests the server and its Ollama dependency on both architectures. It checks the empty runtime image before publishing the versioned tag and `latest`. Run `bash tool/test-headless.sh` on Linux with Docker Compose to test a disposable installation locally.
