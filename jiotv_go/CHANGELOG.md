# Changelog

## 3.22.0.1

- Fix container entrypoint on Alpine/`ghcr.io/home-assistant/base` (remove `/usr/bin/tini` path assumption; run `/usr/local/bin/ha-entrypoint.sh` directly).

## 3.22.0

- Initial Home Assistant add-on using official `jiotv-go/jiotv_go` release `v3.22.0` (`amd64`, `aarch64`, `armv7`, `i386`).
- Persistent `/data/jiotv_go` storage for JioTV credentials, playlists, and EPG cache.
- Full configuration mapping to `JIOTV_*` environment variables via Home Assistant add-on UI.
