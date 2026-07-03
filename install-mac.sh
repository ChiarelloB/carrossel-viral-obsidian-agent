#!/usr/bin/env bash
set -euo pipefail

MODO_OBSIDIAN="${BC_OBSIDIAN_MODE:-}"
DAILY_TIME="${BC_DAILY_TIME:-}"
AGENT="${BC_AGENT:-}"
TARGET_VAULT_PATH="${BC_TARGET_VAULT_PATH:-}"
REPO_OWNER="${BC_REPO_OWNER:-ChiarelloB}"
REPO_NAME="${BC_REPO_NAME:-carrossel-viral-obsidian-agent}"
BRANCH="${BC_BRANCH:-main}"

CREATOR="Bruno Chiarello"
INSTALL_BASE="${HOME}/Library/Application Support/BrunoChiarello/CarrosselViralObsidianAgent"
DOWNLOAD_URL="https://github.com/${REPO_OWNER}/${REPO_NAME}/archive/refs/heads/${BRANCH}.zip"
TEMP_ROOT="$(mktemp -d "${TMPDIR:-/tmp}/bc-carrossel-agent.XXXXXX")"
ZIP_PATH="${TEMP_ROOT}/source.zip"

cleanup() {
  rm -rf "$TEMP_ROOT"
}
trap cleanup EXIT

ask_mode() {
  echo ""
  echo "Como voce quer instalar no Obsidian?"
  echo "1 = Vault separado no Obsidian (recomendado)"
  echo "2 = Pasta dentro do Obsidian/vault atual"
  read -r -p "Escolha 1 ou 2: " choice
  case "$choice" in
    1) echo "separado" ;;
    2) echo "atual" ;;
    *) echo "Opcao invalida. Use 1 ou 2." >&2; exit 1 ;;
  esac
}

ask_agent() {
  echo ""
  echo "Qual agente deve rodar a rotina diaria?"
  echo "1 = Codex (recomendado)"
  echo "2 = Claude Code"
  read -r -p "Escolha 1 ou 2: " choice
  case "${choice:-1}" in
    1) echo "codex" ;;
    2) echo "claude" ;;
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
  echo "Horario invalido. Use formato 24h HH:mm, exemplo 08:30." >&2
  exit 1
fi

if [[ -z "$AGENT" ]]; then
  AGENT="$(ask_agent)"
fi

if [[ "$AGENT" != "codex" && "$AGENT" != "claude" ]]; then
  echo "Agent invalido. Use 'codex' ou 'claude'." >&2
  exit 1
fi

mkdir -p "$INSTALL_BASE"

echo ""
echo "Baixando agente de carrossel criado por ${CREATOR}..."
curl -fsSL "$DOWNLOAD_URL" -o "$ZIP_PATH"
unzip -q "$ZIP_PATH" -d "$TEMP_ROOT"

EXTRACTED_ROOT="${TEMP_ROOT}/${REPO_NAME}-${BRANCH}"
SOURCE_VAULT="${EXTRACTED_ROOT}/Obsidian Vault"

if [[ ! -d "$SOURCE_VAULT" ]]; then
  echo "Pacote baixado nao contem a pasta 'Obsidian Vault'." >&2
  exit 1
fi

DEST_VAULT="${INSTALL_BASE}/Obsidian Vault"

if [[ -d "$DEST_VAULT" ]]; then
  BACKUP="${INSTALL_BASE}/Obsidian Vault.backup-$(date +%Y%m%d-%H%M%S)"
  mv "$DEST_VAULT" "$BACKUP"
fi

cp -R "$SOURCE_VAULT" "$INSTALL_BASE/"
chmod +x "$DEST_VAULT"/scripts/*.sh 2>/dev/null || true

SETUP_SCRIPT="${DEST_VAULT}/scripts/setup-primeira-configuracao.sh"
if [[ ! -f "$SETUP_SCRIPT" ]]; then
  echo "Script de primeira configuracao nao encontrado: $SETUP_SCRIPT" >&2
  exit 1
fi

SETUP_ARGS=(--modo "$MODO_OBSIDIAN" --time "$DAILY_TIME" --agent "$AGENT")
if [[ -n "$TARGET_VAULT_PATH" ]]; then
  SETUP_ARGS+=(--target-vault-path "$TARGET_VAULT_PATH")
fi

(cd "$DEST_VAULT" && "$SETUP_SCRIPT" "${SETUP_ARGS[@]}")

echo ""
echo "Instalacao concluida."
echo "Criador: $CREATOR"
echo "Pasta local: $DEST_VAULT"
echo "Modo Obsidian: $MODO_OBSIDIAN"
echo "Rotina diaria: $DAILY_TIME ($AGENT)"
echo ""
echo "Para abrir no Obsidian, use o vault registrado ou a pasta instalada."
