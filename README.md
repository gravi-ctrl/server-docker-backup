# 🐳 Server Docker Stacks

[![Stacks](https://img.shields.io/github/actions/workflow/status/gravi-ctrl/server-docker-backup/ci.yml?branch=main&label=stacks)](https://github.com/gravi-ctrl/server-docker-backup/actions/workflows/ci.yml)
[![Security](https://img.shields.io/github/actions/workflow/status/gravi-ctrl/server-docker-backup/security.yml?branch=main&label=security)](https://github.com/gravi-ctrl/server-docker-backup/actions/workflows/security.yml)
[![Renovate config](https://img.shields.io/github/actions/workflow/status/gravi-ctrl/server-docker-backup/renovate-config-check.yml?branch=main&label=renovate%20config)](https://github.com/gravi-ctrl/server-docker-backup/actions/workflows/renovate-config-check.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](./LICENSE)

The Docker Compose stacks running on my home server (`/opt/stacks`).
Updates arrive as pull requests, are checked in CI, and are deployed
automatically after merging.

## What runs here

| Area | Stacks |
|---|---|
| Access and networking | Nginx Proxy Manager, Pi-hole, Pocket ID, Tinyauth |
| Files and documents | Nextcloud, Syncthing, Paperless-ngx |
| Media and downloads | Jellyfin, Audiobookshelf, RomM, *arr apps, qBittorrent, JDownloader |
| Automation | n8n, wifi-robot (my own image for toggling guest Wi-Fi) |
| Monitoring and management | Uptime Kuma, Scrutiny, Glances, Dockge, Homepage |

Details for each are on the [live dashboard](https://gravi-ctrl.github.io/server-docker-backup/).

## How updates work

- Images are pinned by version and digest (Scrutiny is the exception, and never automerges), and Renovate opens the update PRs.
- Low-risk updates automerge once checks pass. Minor and major versions,
  and version bumps of critical or stateful services, wait for me.
- The server deploys merged changes to running stacks and rolls back failed
  updates, except where rollback is unsafe, such as database migrations.
- Secrets are not in git. Each `.env` is covered by the encrypted backup.

The deploy and restore scripts live in [homelab-blueprint](https://github.com/gravi-ctrl/homelab-blueprint).

More: [deploys](https://github.com/gravi-ctrl/homelab-blueprint/blob/main/docs/deploys.md) ·
[CI and Renovate](https://github.com/gravi-ctrl/homelab-blueprint/blob/main/docs/repos-and-ci.md) ·
[restoring](https://github.com/gravi-ctrl/homelab-blueprint/blob/main/docs/recovery.md)
