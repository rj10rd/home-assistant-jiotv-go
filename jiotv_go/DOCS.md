# JioTV Go Add-on

Watch JioTV Live TV in your browser or stream channels to any IPTV client (VLC, Kodi, TiviMate, etc.) on your network using [JioTV Go](https://github.com/jiotv-go/jiotv_go).

## First-Time Login

1. Install and start the **JioTV Go** add-on.
2. Click **Open Web UI** (port `5001`).
3. Log in with your Jio mobile number and OTP inside the web interface. Your credentials are stored persistently in `/data/jiotv_go`.

## IPTV Playlist & EPG URLs

Point any IPTV player on your LAN to:

- **M3U Playlist:** `http://<HOME_ASSISTANT_IP>:5001/playlist.m3u`
- **EPG XMLTV (when `epg: true`):** `http://<HOME_ASSISTANT_IP>:5001/epg.xml.gz`

## Custom Channels

This add-on maps Home Assistant's `addon_config` directory to `/config` (read/write) and `share` to `/share` (read-only). Place a `custom-channels.json` or `custom-channels.yml` file in your add-on config directory and set `custom_channels_file` to `/config/custom-channels.json`.

## Configuration Options

| Option | Default | Description |
| --- | --- | --- |
| `epg` | `false` | Enable EPG generation at `/epg.xml.gz`. |
| `drm` | `true` | Enable DRM playback support. |
| `disable_ts_handler` | `false` | Redirect TS streams directly to JioTV APIs instead of proxying. |
| `disable_url_encryption` | `false` | Disable signed/encrypted stream URLs. |
| `disable_logout` | `false` | Disable the logout button in the web UI. |
| `title` | `"JioTV Go"` | Custom webpage title. |
| `proxy` | `""` | Optional HTTP/SOCKS5 proxy URL. |
| `custom_channels_file` | `""` | Path to custom channels JSON/YAML file. |
| `default_categories` | `""` | Comma-separated default category IDs (e.g. `5,6`). |
| `default_languages` | `""` | Comma-separated default language IDs (e.g. `1,6`). |
| `log_to_stdout` | `true` | Stream logs to the add-on **Log** tab. |
| `debug` | `false` | Enable verbose debug logs. |
