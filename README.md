# 🐳 Server Docker Stacks

[![Stacks](https://img.shields.io/github/actions/workflow/status/gravi-ctrl/server-docker-backup/ci.yml?branch=main&label=stacks)](https://github.com/gravi-ctrl/server-docker-backup/actions/workflows/ci.yml)
[![Security](https://img.shields.io/github/actions/workflow/status/gravi-ctrl/server-docker-backup/security.yml?branch=main&label=security)](https://github.com/gravi-ctrl/server-docker-backup/actions/workflows/security.yml)
[![Renovate config](https://img.shields.io/github/actions/workflow/status/gravi-ctrl/server-docker-backup/renovate-config-check.yml?branch=main&label=renovate%20config)](https://github.com/gravi-ctrl/server-docker-backup/actions/workflows/renovate-config-check.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](./LICENSE)

Docker Compose configs for all services running in `/opt/stacks` on the home server.
No `.env` files are included — secrets live in the encrypted weekly backup.

🖥️ **Live Interactive Dashboard:** 
* [gravi-ctrl.github.io/server-docker-backup](https://gravi-ctrl.github.io/server-docker-backup/)

For restoration instructions, see **[Phase 3 — Docker & Finalize](https://github.com/gravi-ctrl/homelab-blueprint#phase-3--docker--finalize)** in homelab-blueprint.
