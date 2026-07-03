#!/usr/bin/env bash
set -euo pipefail

DAILY_TIME=""
AGENT="codex"
LABEL="com.brunochiarello.carrosselviral"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --time)
      DAILY_TIME="$2"; shift 2 ;;
    --agent)
      AGENT="$2"; shift 2 ;;
    --label)
      LABEL="$2"; shift 2 ;;
    *)
      echo "Argumento desconhecido: $1" >&2; exit 1 ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VAULT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
RUN_SCRIPT="${SCRIPT_DIR}/rodar-rotina-diaria.sh"
CONFIG_PATH="${VAULT_ROOT}/rotinas/agendamento.json"
PLIST_PATH="${HOME}/Library/LaunchAgents/${LABEL}.plist"
LOG_DIR="${VAULT_ROOT}/logs"

if [[ -z "$DAILY_TIME" ]]; then
  read -r -p "Que horas voce quer que eu rode isso todo dia? Use HH:mm, exemplo 08:30: " DAILY_TIME
fi

if [[ ! "$DAILY_TIME" =~ ^([01][0-9]|2[0-3]):[0-5][0-9]$ ]]; then
  echo "Horario invalido. Use formato 24h HH:mm, exemplo 08:30 ou 18:00." >&2
  exit 1
fi

if [[ "$AGENT" != "codex" && "$AGENT" != "claude" ]]; then
  echo "Agent invalido. Use 'codex' ou 'claude'." >&2
  exit 1
fi

if [[ ! -f "$RUN_SCRIPT" ]]; then
  echo "Script de rotina nao encontrado: $RUN_SCRIPT" >&2
  exit 1
fi

HOUR="${DAILY_TIME%%:*}"
MINUTE="${DAILY_TIME##*:}"
HOUR="$((10#$HOUR))"
MINUTE="$((10#$MINUTE))"

mkdir -p "$(dirname "$PLIST_PATH")" "$LOG_DIR" "$(dirname "$CONFIG_PATH")"
chmod +x "$RUN_SCRIPT"

cat > "$PLIST_PATH" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>${LABEL}</string>
  <key>ProgramArguments</key>
  <array>
    <string>/bin/bash</string>
    <string>${RUN_SCRIPT}</string>
    <string>--agent</string>
    <string>${AGENT}</string>
  </array>
  <key>WorkingDirectory</key>
  <string>${VAULT_ROOT}</string>
  <key>StartCalendarInterval</key>
  <dict>
    <key>Hour</key>
    <integer>${HOUR}</integer>
    <key>Minute</key>
    <integer>${MINUTE}</integer>
  </dict>
  <key>RunAtLoad</key>
  <false/>
  <key>StandardOutPath</key>
  <string>${LOG_DIR}/launchd.out.log</string>
  <key>StandardErrorPath</key>
  <string>${LOG_DIR}/launchd.err.log</string>
</dict>
</plist>
PLIST

launchctl bootout "gui/$(id -u)" "$PLIST_PATH" >/dev/null 2>&1 || true
launchctl bootstrap "gui/$(id -u)" "$PLIST_PATH" >/dev/null 2>&1 || launchctl load "$PLIST_PATH"
launchctl enable "gui/$(id -u)/${LABEL}" >/dev/null 2>&1 || true

cat > "$CONFIG_PATH" <<JSON
{
  "label": "$LABEL",
  "time": "$DAILY_TIME",
  "agent": "$AGENT",
  "vaultRoot": "$VAULT_ROOT",
  "runScript": "$RUN_SCRIPT",
  "plist": "$PLIST_PATH",
  "createdAt": "$(date +%Y-%m-%dT%H:%M:%S)"
}
JSON

echo "Agendamento criado com sucesso."
echo "Label: $LABEL"
echo "Horario: $DAILY_TIME"
echo "Agente: $AGENT"
echo "Config: $CONFIG_PATH"
