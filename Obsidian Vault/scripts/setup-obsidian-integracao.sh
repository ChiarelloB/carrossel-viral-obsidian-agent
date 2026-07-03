#!/usr/bin/env bash
set -euo pipefail

MODO=""
TARGET_VAULT_PATH=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --modo)
      MODO="$2"; shift 2 ;;
    --target-vault-path)
      TARGET_VAULT_PATH="$2"; shift 2 ;;
    *)
      echo "Argumento desconhecido: $1" >&2; exit 1 ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VAULT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
OBSIDIAN_DIR="${HOME}/Library/Application Support/obsidian"
CONFIG_PATH="${OBSIDIAN_DIR}/obsidian.json"
STATE_PATH="${VAULT_ROOT}/rotinas/instalacao-obsidian.json"
ACTIVE_VAULT_FILE="${VAULT_ROOT}/rotinas/vault-ativo.txt"

json_escape() {
  printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'
}

write_state_separado() {
  mkdir -p "$(dirname "$STATE_PATH")"
  cat > "$STATE_PATH" <<JSON
{
  "mode": "separado",
  "vaultPath": "$(json_escape "$VAULT_ROOT")",
  "obsidianConfig": "$(json_escape "$CONFIG_PATH")"
}
JSON
  printf '%s' "$VAULT_ROOT" > "$ACTIVE_VAULT_FILE"
}

write_state_atual() {
  local target="$1"
  local dest="$2"
  mkdir -p "$(dirname "$STATE_PATH")"
  cat > "$STATE_PATH" <<JSON
{
  "mode": "atual",
  "currentVaultPath": "$(json_escape "$target")",
  "installedFolder": "$(json_escape "$dest")"
}
JSON
  mkdir -p "${dest}/rotinas"
  cp "$STATE_PATH" "${dest}/rotinas/instalacao-obsidian.json"
  printf '%s' "$dest" > "$ACTIVE_VAULT_FILE"
}

detect_current_vault() {
  if [[ -n "$TARGET_VAULT_PATH" ]]; then
    printf '%s' "$TARGET_VAULT_PATH"
    return 0
  fi

  if command -v python3 >/dev/null 2>&1 && [[ -f "$CONFIG_PATH" ]]; then
    local detected
    if detected="$(python3 - "$CONFIG_PATH" <<'PY'
import json, sys
from pathlib import Path

path = Path(sys.argv[1])
try:
    data = json.loads(path.read_text(encoding="utf-8"))
except Exception:
    sys.exit(1)

vaults = data.get("vaults") or {}
items = list(vaults.values())
opened = next((v for v in items if v.get("open") is True and v.get("path")), None)
if opened:
    print(opened["path"])
    sys.exit(0)

latest = sorted((v for v in items if v.get("path")), key=lambda v: int(v.get("ts") or 0), reverse=True)
if latest:
    print(latest[0]["path"])
    sys.exit(0)

sys.exit(1)
PY
    )"; then
      printf '%s' "$detected"
      return 0
    fi
  fi

  return 1
}

if [[ -z "$MODO" ]]; then
  echo "Como voce quer instalar no Obsidian?"
  echo "1 = criar/registrar como vault separado (recomendado)"
  echo "2 = adicionar como pasta dentro do vault atual"
  read -r -p "Escolha 1 ou 2: " choice
  case "$choice" in
    1) MODO="separado" ;;
    2) MODO="atual" ;;
    *) echo "Opcao invalida. Use 1 ou 2." >&2; exit 1 ;;
  esac
fi

if [[ "$MODO" != "separado" && "$MODO" != "atual" ]]; then
  echo "Modo invalido. Use 'separado' ou 'atual'." >&2
  exit 1
fi

if [[ "$MODO" == "separado" ]]; then
  mkdir -p "$OBSIDIAN_DIR"
  if command -v python3 >/dev/null 2>&1; then
    python3 - "$CONFIG_PATH" "$VAULT_ROOT" <<'PY'
import json, shutil, sys, time, uuid
from pathlib import Path

config_path = Path(sys.argv[1])
vault_root = sys.argv[2]
config_path.parent.mkdir(parents=True, exist_ok=True)

if config_path.exists():
    try:
        data = json.loads(config_path.read_text(encoding="utf-8"))
    except Exception:
        data = {}
    stamp = time.strftime("%Y%m%d-%H%M%S")
    shutil.copy2(config_path, str(config_path) + ".bak-" + stamp)
else:
    data = {}

vaults = data.setdefault("vaults", {})
now = int(time.time() * 1000)
existing = None
for key, value in vaults.items():
    if value.get("path") == vault_root:
        existing = key
        break

if existing:
    vaults[existing]["ts"] = now
else:
    key = uuid.uuid4().hex[:16]
    while key in vaults:
        key = uuid.uuid4().hex[:16]
    vaults[key] = {"path": vault_root, "ts": now}

config_path.write_text(json.dumps(data, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
PY
  else
    echo "python3 nao encontrado. O vault foi instalado, mas o registro automatico no Obsidian pode precisar ser feito manualmente." >&2
  fi

  write_state_separado
else
  TARGET="$(detect_current_vault || true)"
  if [[ -z "$TARGET" ]]; then
    read -r -p "Nao encontrei um vault atual. Cole o caminho do vault do Obsidian: " TARGET
  fi

  if [[ ! -d "$TARGET" ]]; then
    echo "Vault de destino nao encontrado: $TARGET" >&2
    exit 1
  fi

  DEST="${TARGET}/Agente Carrossel Viral"
  if [[ -e "$DEST" ]]; then
    DEST="${TARGET}/Agente Carrossel Viral - $(date +%Y-%m-%d-%H-%M)"
  fi

  mkdir -p "$DEST"
  cp -R "$VAULT_ROOT"/. "$DEST"/
  chmod +x "$DEST"/scripts/*.sh 2>/dev/null || true
  write_state_atual "$TARGET" "$DEST"
fi

echo "Instalacao no Obsidian configurada."
cat "$STATE_PATH"
