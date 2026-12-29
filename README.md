<img src="assets/manaserver.png" width="96" alt="Mana Server">

# Mana Server

Manage your library from a PC or tablet. Browse series by cover, set private folder permissions, import books through Connections and pair devices for reading and sync. This repository contains the [headless Linux edition of Mana Server](https://www.manareader.com/server/). The [Windows edition](https://www.manareader.com/windows/) shares a window with Mana Reader.

## Quick start

On Linux AMD64 or ARM64, run this with a recent [Docker Compose](https://docs.docker.com/compose/how-tos/oci-artifact/). It downloads and starts [Mana Server](https://github.com/ManaReader/ManaServer/pkgs/container/manaserver) and the required [Ollama](https://docs.ollama.com/docker) service. No account or setup file needed.

```sh
docker compose -f oci://ghcr.io/manareader/manaserver:compose up --wait
```

The new library starts empty and only the Docker host can connect by default. For a NAS, PC or tablet, [set the LAN address](docs/headless-linux.md#start-a-new-server). To scan a library on disk, use the [books folder setup](docs/headless-linux.md#install-with-a-books-folder). Existing installations should [keep their original data volume](docs/headless-linux.md#upgrade-an-existing-library).

Request a one-time console code on the Docker host.

```sh
docker exec manaserver /manaserver login
```

Open **https://127.0.0.1:49737** on that host or use the configured LAN address. Compare the certificate fingerprint with the terminal output before entering the code. Use **Connections** to import books.

## Connect your library and devices

- [Open the console on a tablet or another PC](docs/headless-linux.md#use-a-pc-or-tablet-on-the-lan). Use a trusted local network and keep the ports off the public internet.
- [Set up private folders and pair readers](docs/headless-linux.md#pair-mana-reader). Mounted originals are read-only.
- [Check Ollama](docs/headless-linux.md#ollama). It stores its models in a separate volume. The installation keeps its API internal and downloads no models.
- [Build from source](docs/headless-linux.md#build-from-source) or [upgrade an existing installation](docs/headless-linux.md#upgrade-an-existing-library).

## Releases

The [release workflow](https://github.com/ManaReader/ManaServer/actions/workflows/publish-manaserver.yml) tests the server and its Ollama dependency on both architectures. It checks the empty runtime image before publishing the versioned tag and `latest`. The [Compose workflow](https://github.com/ManaReader/ManaServer/actions/workflows/publish-compose.yml) checks an anonymous install of the versioned package before promoting it to `:compose`. Run `bash tool/test-headless.sh` on Linux with Docker Compose to test a disposable installation locally.
