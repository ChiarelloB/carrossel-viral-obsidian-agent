#!/usr/bin/env bash
set -euo pipefail

AGENT="codex"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --agent)
      AGENT="$2"; shift 2 ;;
    *)
      echo "Argumento desconhecido: $1" >&2; exit 1 ;;
  esac
done

if [[ "$AGENT" != "codex" && "$AGENT" != "claude" ]]; then
  echo "Agent invalido. Use 'codex' ou 'claude'." >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VAULT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
LOGS_DIR="${VAULT_ROOT}/logs"
EXEC_DIR="${VAULT_ROOT}/rotinas/execucoes"
PROMPT_FILE="${VAULT_ROOT}/rotinas/PROMPT_ROTINA_DIARIA.md"

mkdir -p "$LOGS_DIR" "$EXEC_DIR"

STAMP="$(date +%Y-%m-%d_%H-%M-%S)"
DAILY_REQUEST="${EXEC_DIR}/${STAMP}-pedido-rotina-diaria.md"
LOG_FILE="${LOGS_DIR}/${STAMP}-rotina-diaria-${AGENT}.log"

if [[ ! -f "$PROMPT_FILE" ]]; then
  echo "Prompt de rotina nao encontrado: $PROMPT_FILE" >&2
  exit 1
fi

PROMPT="$(cat "$PROMPT_FILE")"
printf '%s' "$PROMPT" > "$DAILY_REQUEST"

cd "$VAULT_ROOT"

if [[ "$AGENT" == "codex" ]]; then
  if ! command -v codex >/dev/null 2>&1; then
    echo "Codex CLI nao encontrado no PATH." >&2
    exit 1
  fi
  codex exec --cd "$VAULT_ROOT" --sandbox danger-full-access --ask-for-approval never "$PROMPT" >"$LOG_FILE" 2>&1
else
  if ! command -v claude >/dev/null 2>&1; then
    echo "Claude Code CLI nao encontrado no PATH." >&2
    exit 1
  fi
  claude --print --permission-mode dontAsk --add-dir "$VAULT_ROOT" "$PROMPT" >"$LOG_FILE" 2>&1
fi

echo "Rotina diaria concluida. Log: $LOG_FILE"
