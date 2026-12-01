<p align="right"><a href="README.md">English</a></p>

<p align="center"><img src=".github/readme/banner-fr.svg" width="100%" alt="FreeSpeech · Serveurs. Relais, notifications et annuaire à héberger."></p>

Ce dépôt contient les serveurs de [FreeSpeech](https://github.com/rebisway/freespeech), messagerie chiffrée de bout en bout : ASP.NET Core 10, à héberger soi-même.

## Architecture

```mermaid
flowchart LR
    A["Application A"] <-- WebSocket --> R1["Relais 1"]
    B["Application B"] <-- WebSocket --> R2["Relais 2"]
    R1 <-- "S2S" --> R2
    R2 --> P["Passerelle de notifications"] --> F["FCM"]
    R1 -.-> D["Annuaire"]
    A -.-> D
```

| Serveur | Projet | Rôle |
|---|---|---|
| Relais | `freespeech.relay` | Achemine les messages entre les appareils connectés, sans les conserver ; public ou réservé aux identités autorisées |
| Passerelle de notifications | `freespeech.push` | Réveille les téléphones par un message sans contenu ; seule détentrice des identifiants FCM |
| Annuaire | `freespeech.directory` | Indique à une nouvelle application des relais qui acceptent des comptes |

Deux serveurs ne se parlent qu’après acceptation par leurs deux administrateurs ; chacun s’identifie par sa propre clé, sans secret partagé.

## Installation

Sur Ubuntu avec nginx et systemd : [installer un relais](doc/fr/INSTALL_RELAY.fr.md), [la passerelle](doc/fr/INSTALL_PUSH.fr.md), [un annuaire](doc/fr/INSTALL_DIRECTORY.fr.md), ou [plusieurs serveurs sur une machine](doc/fr/INSTALL_HOST.fr.md).

## Administration

Chaque serveur se règle à chaud par sa commande `admin`, utilisable depuis la machine seulement, et signale par `check` un secret absent ou trop faible. Voir le [guide d’administration](doc/fr/ADMINISTRATION.fr.md).

## Compilation

```bash
dotnet build FreeSpeech.Server.slnx
```

Le dépôt `freespeech-common` doit se trouver à côté de celui-ci. [Détails](doc/fr/BUILD.fr.md).

## Documentation

| Sujet | Français | English |
|---|---|---|
| Installer un relais | [INSTALL_RELAY.fr.md](doc/fr/INSTALL_RELAY.fr.md) | [INSTALL_RELAY.en.md](doc/en/INSTALL_RELAY.en.md) |
| Installer la passerelle de notifications | [INSTALL_PUSH.fr.md](doc/fr/INSTALL_PUSH.fr.md) | [INSTALL_PUSH.en.md](doc/en/INSTALL_PUSH.en.md) |
| Installer un annuaire | [INSTALL_DIRECTORY.fr.md](doc/fr/INSTALL_DIRECTORY.fr.md) | [INSTALL_DIRECTORY.en.md](doc/en/INSTALL_DIRECTORY.en.md) |
| Plusieurs serveurs sur une machine | [INSTALL_HOST.fr.md](doc/fr/INSTALL_HOST.fr.md) | [INSTALL_HOST.en.md](doc/en/INSTALL_HOST.en.md) |
| Administration | [ADMINISTRATION.fr.md](doc/fr/ADMINISTRATION.fr.md) | [ADMINISTRATION.en.md](doc/en/ADMINISTRATION.en.md) |
| Ligne de commande du relais | [cli-relay.fr.md](doc/fr/cli-relay.fr.md) | [cli-relay.en.md](doc/en/cli-relay.en.md) |
| Ligne de commande de la passerelle | [cli-push.fr.md](doc/fr/cli-push.fr.md) | [cli-push.en.md](doc/en/cli-push.en.md) |
| Ligne de commande de l’annuaire | [cli-directory.fr.md](doc/fr/cli-directory.fr.md) | [cli-directory.en.md](doc/en/cli-directory.en.md) |
| Diagrammes de classes | [doc/diagrams/](doc/diagrams/) | [doc/diagrams/](doc/diagrams/) |
| Compiler les serveurs | [BUILD.fr.md](doc/fr/BUILD.fr.md) | [BUILD.en.md](doc/en/BUILD.en.md) |

## Les autres dépôts

| Dépôt | Contenu |
|---|---|
| [freespeech](https://github.com/rebisway/freespeech) | Présentation du projet |
| [freespeech-common](https://github.com/rebisway/freespeech-common) | Protocole et bibliothèque partagée |
| [freespeech-client](https://github.com/rebisway/freespeech-client) | Applications Android, Windows et Linux |

## Contribuer

Les signalements, les relectures, les tests et les corrections sont les bienvenus. Pour signaler une faille de sécurité, écrivez à <contact@rebisway.com>.

## Licence

[GNU AGPL v3.0 ou ultérieure](LICENSE) · © 2024-2026 Thomas Gourgnier
