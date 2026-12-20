# JioTV Go Home Assistant Add-on Repository

This repository packages [JioTV Go](https://github.com/jiotv-go/jiotv_go) (`v3.22.0`) as a Home Assistant App (Add-on) so you can watch Live TV in your browser and expose an M3U IPTV playlist & EPG on your local network.

## Included Add-ons

- **[JioTV Go](./jiotv_go/README.md)** (`jiotv_go`): Lightweight Go-based JioTV web interface, IPTV M3U playlist (`:5001/playlist.m3u`), and EPG server (`:5001/epg.xml.gz`).

## Installation

### Option 1: Local Add-on

1. Copy the [`jiotv_go/`](./jiotv_go) folder into `/addons/jiotv_go` on your Home Assistant host.
2. Go to **Settings → Apps (Add-ons) → Add-on Store → ⋮ → Check for updates**.
3. Scroll down to **Local add-ons**, select **JioTV Go**, and click **Install**.

### Option 2: Git Repository

1. Push this directory (`home-assistant-jiotv-go`) to a public GitHub repository.
2. In Home Assistant, go to **Settings → Apps (Add-ons) → Add-on Store → ⋮ → Repositories**.
3. Paste your repository URL and click **Add**.
4. Install **JioTV Go** from the store.

## Automated Updates

This repository includes [`.github/workflows/update-jiotv-go.yml`](.github/workflows/update-jiotv-go.yml), which checks `jiotv-go/jiotv_go` daily for new releases, verifies the Linux release binaries exist, and automatically bumps `jiotv_go/Dockerfile`, `jiotv_go/config.yaml`, and `jiotv_go/CHANGELOG.md`.
