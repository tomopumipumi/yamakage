#!/usr/bin/env bash
set -euo pipefail

CIQ_DIR="$HOME/.Garmin/ConnectIQ"
CIQ_CURRENT_CFG="$CIQ_DIR/current-sdk.cfg"

resolve_latest_sdk() {
    local latest
    latest="$(find "$CIQ_DIR/Sdks" -mindepth 1 -maxdepth 1 -type d -name 'connectiq-sdk-*' 2>/dev/null | sort -V | tail -n 1 || true)"
    if [ -n "$latest" ] && [ -d "$latest/bin" ]; then
        printf '%s/\n' "$latest" > "$CIQ_CURRENT_CFG"
        echo "$latest/bin"
    fi
}

if [ -z "${GARMIN_SDK_BIN:-}" ]; then
    if [ -f "$CIQ_CURRENT_CFG" ]; then
        cfg_dir="$(tr -d '\r\n' < "$CIQ_CURRENT_CFG")"
        if [ -d "${cfg_dir}bin" ]; then
            export GARMIN_SDK_BIN="${cfg_dir}bin"
        fi
    fi
fi

if [ -z "${GARMIN_SDK_BIN:-}" ]; then
    detected_bin="$(resolve_latest_sdk)"
    if [ -n "$detected_bin" ]; then
        export GARMIN_SDK_BIN="$detected_bin"
    else
        echo "[entrypoint] ERROR: Connect IQ SDK not found under $CIQ_DIR/Sdks." >&2
        echo "[entrypoint] Mount the shared SDK volume (e.g. garmin-sdks-shared) or set GARMIN_SDK_BIN." >&2
        exit 1
    fi
fi

export PATH="$GARMIN_SDK_BIN:$PATH"

unset WAYLAND_DISPLAY

exec "$@"