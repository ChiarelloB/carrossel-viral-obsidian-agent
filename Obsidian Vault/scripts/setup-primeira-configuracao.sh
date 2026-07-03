#!/usr/bin/env bash
set -euo pipefail

MODO_OBSIDIAN="${BC_OBSIDIAN_MODE:-}"
TARGET_VAULT_PATH="${BC_TARGET_VAULT_PATH:-}"
DAILY_TIME="${BC_DAILY_TIME:-}"
AGENT="${BC_AGENT:-codex}"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --modo|--modo-obsidian)
      MODO_OBSIDIAN="$2"; shift 2 ;;
    --target-vault-path)
      TARGET_VAULT_PATH="$2"; shift 2 ;;
    --time)
      DAILY_TIME="$2"; shift 2 ;;
    --agent)
      AGENT="$2"; shift 2 ;;
    *)
      echo "Argumento desconhecido: $1" >&2; exit 1 ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VAULT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
INSTALL_SCRIPT="${SCRIPT_DIR}/setup-obsidian-integracao.sh"
SCHEDULE_SCRIPT="${SCRIPT_DIR}/setup-agendamento-diario.sh"
STATE_PATH="${VAULT_ROOT}/rotinas/primeira-configuracao.json"

ask_mode() {
  echo "Como voce quer instalar no Obsidian?"
  echo "1 = criar/registrar como vault separado (recomendado)"
  echo "2 = adicionar como pasta dentro do vault atual"
  read -r -p "Escolha 1 ou 2: " choice
  case "$choice" in
    1) echo "separado" ;;
    2) echo "atual" ;;
    *) echo "Opcao invalida. Use 1 ou 2." >&2; exit 1 ;;
  esac
}

if [[ -z "$MODO_OBSIDIAN" ]]; then
  MODO_OBSIDIAN="$(ask_mode)"
fi

if [[ "$MODO_OBSIDIAN" != "separado" && "$MODO_OBSIDIAN" != "atual" ]]; then
  echo "Modo invalido. Use 'separado' ou 'atual'." >&2
  exit 1
fi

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

INSTALL_ARGS=(--modo "$MODO_OBSIDIAN")
if [[ -n "$TARGET_VAULT_PATH" ]]; then
  INSTALL_ARGS+=(--target-vault-path "$TARGET_VAULT_PATH")
fi

"$INSTALL_SCRIPT" "${INSTALL_ARGS[@]}"

ACTIVE_VAULT_FILE="${VAULT_ROOT}/rotinas/vault-ativo.txt"
if [[ -f "$ACTIVE_VAULT_FILE" ]]; then
  ACTIVE_VAULT="$(cat "$ACTIVE_VAULT_FILE")"
else
  ACTIVE_VAULT="$VAULT_ROOT"
fi

ACTIVE_SCRIPT_DIR="${ACTIVE_VAULT}/scripts"
"${ACTIVE_SCRIPT_DIR}/setup-agendamento-diario.sh" --time "$DAILY_TIME" --agent "$AGENT"

STATE_PATH="${ACTIVE_VAULT}/rotinas/primeira-configuracao.json"
mkdir -p "$(dirname "$STATE_PATH")"

cat > "$STATE_PATH" <<JSON
{
  "modoObsidian": "$MODO_OBSIDIAN",
  "targetVaultPath": "$TARGET_VAULT_PATH",
  "time": "$DAILY_TIME",
  "agent": "$AGENT",
  "configuredAt": "$(date +%Y-%m-%dT%H:%M:%S)"
}
JSON

echo "Primeira configuracao concluida."
echo "Estado: $STATE_PATH"
