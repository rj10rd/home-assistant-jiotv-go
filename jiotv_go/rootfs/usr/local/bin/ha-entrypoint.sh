#!/bin/sh
set -eu

OPTIONS_FILE="/data/options.json"
DATA_DIR="/data/jiotv_go"

mkdir -p "$DATA_DIR"

read_option() {
  key="$1"
  default="$2"
  if [ -f "$OPTIONS_FILE" ]; then
    val="$(jq -r --arg k "$key" 'if has($k) and .[$k] != null then (.[$k] | tostring) else "" end' "$OPTIONS_FILE")"
    if [ -n "$val" ]; then
      printf '%s' "$val"
      return
    fi
  fi
  printf '%s' "$default"
}

export JIOTV_PATH_PREFIX="$DATA_DIR"
export JIOTV_EPG="$(read_option "epg" "false")"
export JIOTV_DRM="$(read_option "drm" "true")"
export JIOTV_DISABLE_TS_HANDLER="$(read_option "disable_ts_handler" "false")"
export JIOTV_DISABLE_URL_ENCRYPTION="$(read_option "disable_url_encryption" "false")"
export JIOTV_DISABLE_LOGOUT="$(read_option "disable_logout" "false")"
export JIOTV_LOG_TO_STDOUT="$(read_option "log_to_stdout" "true")"
export JIOTV_DEBUG="$(read_option "debug" "false")"

title="$(read_option "title" "")"
if [ -n "$title" ]; then
  export JIOTV_TITLE="$title"
fi

proxy="$(read_option "proxy" "")"
if [ -n "$proxy" ]; then
  export JIOTV_PROXY="$proxy"
fi

custom_channels_file="$(read_option "custom_channels_file" "")"
if [ -n "$custom_channels_file" ]; then
  export JIOTV_CUSTOM_CHANNELS_FILE="$custom_channels_file"
fi

default_categories="$(read_option "default_categories" "" | tr -d ' ')"
if [ -n "$default_categories" ]; then
  export JIOTV_DEFAULT_CATEGORIES="$default_categories"
fi

default_languages="$(read_option "default_languages" "" | tr -d ' ')"
if [ -n "$default_languages" ]; then
  export JIOTV_DEFAULT_LANGUAGES="$default_languages"
fi

echo "[ha-jiotv-go] Starting JioTV Go on port 5001 (data: $JIOTV_PATH_PREFIX, EPG: $JIOTV_EPG, DRM: $JIOTV_DRM)"

exec /usr/local/bin/jiotv_go --skip-update-check serve --public --port 5001
