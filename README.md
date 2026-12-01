<p align="right"><a href="README.fr.md">Français</a></p>

<p align="center"><img src=".github/readme/banner-en.svg" width="100%" alt="FreeSpeech · Servers. Relay, notifications and directory to host."></p>

This repository holds the servers of [FreeSpeech](https://github.com/rebisway/freespeech), an end-to-end encrypted messenger: ASP.NET Core 10, for you to host.

## Architecture

```mermaid
flowchart LR
    A["App A"] <-- WebSocket --> R1["Relay 1"]
    B["App B"] <-- WebSocket --> R2["Relay 2"]
    R1 <-- "S2S" --> R2
    R2 --> P["Push gateway"] --> F["FCM"]
    R1 -.-> D["Directory"]
    A -.-> D
```

| Server | Project | Role |
|---|---|---|
| Relay | `freespeech.relay` | Passes messages between connected devices without keeping them; public or limited to allowed identities |
| Push gateway | `freespeech.push` | Wakes phones with a content-free message; sole holder of the FCM credentials |
| Directory | `freespeech.directory` | Points a new app to relays that accept accounts |

Two servers talk to each other only once both administrators have accepted; each is identified by its own key, with no shared secret.

## Installation

On Ubuntu with nginx and systemd: [install a relay](doc/en/INSTALL_RELAY.en.md), [the gateway](doc/en/INSTALL_PUSH.en.md), [a directory](doc/en/INSTALL_DIRECTORY.en.md), or [several servers on one machine](doc/en/INSTALL_HOST.en.md).

## Administration

Each server is configured while running through its `admin` command, usable from the machine only, and reports a missing or weak secret with `check`. See the [administration guide](doc/en/ADMINISTRATION.en.md).

## Building

```bash
dotnet build FreeSpeech.Server.slnx
```

The `freespeech-common` repository must sit next to this one. [Details](doc/en/BUILD.en.md).

## Documentation

| Subject | French | English |
|---|---|---|
| Installing a relay | [INSTALL_RELAY.fr.md](doc/fr/INSTALL_RELAY.fr.md) | [INSTALL_RELAY.en.md](doc/en/INSTALL_RELAY.en.md) |
| Installing the push gateway | [INSTALL_PUSH.fr.md](doc/fr/INSTALL_PUSH.fr.md) | [INSTALL_PUSH.en.md](doc/en/INSTALL_PUSH.en.md) |
| Installing a directory | [INSTALL_DIRECTORY.fr.md](doc/fr/INSTALL_DIRECTORY.fr.md) | [INSTALL_DIRECTORY.en.md](doc/en/INSTALL_DIRECTORY.en.md) |
| Several servers on one machine | [INSTALL_HOST.fr.md](doc/fr/INSTALL_HOST.fr.md) | [INSTALL_HOST.en.md](doc/en/INSTALL_HOST.en.md) |
| Administration | [ADMINISTRATION.fr.md](doc/fr/ADMINISTRATION.fr.md) | [ADMINISTRATION.en.md](doc/en/ADMINISTRATION.en.md) |
| Relay command line | [cli-relay.fr.md](doc/fr/cli-relay.fr.md) | [cli-relay.en.md](doc/en/cli-relay.en.md) |
| Push gateway command line | [cli-push.fr.md](doc/fr/cli-push.fr.md) | [cli-push.en.md](doc/en/cli-push.en.md) |
| Directory command line | [cli-directory.fr.md](doc/fr/cli-directory.fr.md) | [cli-directory.en.md](doc/en/cli-directory.en.md) |
| Class diagrams | [doc/diagrams/](doc/diagrams/) | [doc/diagrams/](doc/diagrams/) |
| Building the servers | [BUILD.fr.md](doc/fr/BUILD.fr.md) | [BUILD.en.md](doc/en/BUILD.en.md) |

## Other repositories

| Repository | Content |
|---|---|
| [freespeech](https://github.com/rebisway/freespeech) | Project overview |
| [freespeech-common](https://github.com/rebisway/freespeech-common) | Protocol and shared library |
| [freespeech-client](https://github.com/rebisway/freespeech-client) | Android, Windows and Linux apps |

## Contributing

Bug reports, reviews, tests and fixes are welcome. To report a security vulnerability, write to <contact@rebisway.com>.

## Licence

[GNU AGPL v3.0 or later](LICENSE) · © 2024-2026 Thomas Gourgnier
