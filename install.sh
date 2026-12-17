#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_SKILLS_DIR="$REPO_ROOT/skills"
SOURCE_GEMINI_MD="$REPO_ROOT/templates/GEMINI.md"

TARGET_ROOT="${HOME}/.gemini"
TARGET_SKILLS_DIR="${TARGET_ROOT}/config/skills"
TARGET_GEMINI_MD="${TARGET_ROOT}/GEMINI.md"
TIMESTAMP="$(date +"%Y%m%d_%H%M%S")"
BACKUP_ROOT="${TARGET_ROOT}/backups/${TIMESTAMP}"

GROUPS=()
INSTALL_GEMINI=false
FORCE=false

usage() {
  cat <<EOF
Usage: ./install.sh [options]

Options:
  --groups <list>     Comma-separated groups: all,core,web,flutter,go,rust (default: all)
  --install-gemini    Install templates/GEMINI.md to ~/.gemini/GEMINI.md
  --force             Overwrite existing ~/.gemini/GEMINI.md without prompt (still backed up)
  -h, --help          Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --groups)
      IFS=',' read -ra GROUPS <<< "$2"
      shift 2
      ;;
    --install-gemini)
      INSTALL_GEMINI=true
      shift
      ;;
    --force)
      FORCE=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "[ERROR] Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if [[ ${#GROUPS[@]} -eq 0 ]]; then
  GROUPS=("all")
fi

CORE_SKILLS=(
  "anti-overengineering"
  "anti-sycophancy"
  "context-mode"
  "task-planning"
  "spec-and-tdd"
  "systematic-debugging"
  "verification-and-testing"
  "api-and-security-check"
  "pre-commit-review"
)
WEB_SKILLS=(
  "editorial-web-ui"
  "vercel-react"
  "cloudflare-workers"
  "seo-geo"
)
FLUTTER_SKILLS=(
  "flutter-clean-architecture"
  "flutter-android-ui-design"
)
GO_SKILLS=("go-backend")
RUST_SKILLS=("rust-systems")

SELECTED_SKILLS=()
add_skill() {
  local s="$1"
  for existing in "${SELECTED_SKILLS[@]:-}"; do
    if [[ "$existing" == "$s" ]]; then
      return 0
    fi
  done
  SELECTED_SKILLS+=("$s")
}

for g in "${GROUPS[@]}"; do
  case "$g" in
    all)
      for dir in "$SOURCE_SKILLS_DIR"/*/; do
        add_skill "$(basename "$dir")"
      done
      ;;
    core)
      for s in "${CORE_SKILLS[@]}"; do add_skill "$s"; done
      ;;
    web)
      for s in "${WEB_SKILLS[@]}"; do add_skill "$s"; done
      ;;
    flutter)
      for s in "${FLUTTER_SKILLS[@]}"; do add_skill "$s"; done
      ;;
    go)
      for s in "${GO_SKILLS[@]}"; do add_skill "$s"; done
      ;;
    rust)
      for s in "${RUST_SKILLS[@]}"; do add_skill "$s"; done
      ;;
    *)
      echo "[ERROR] Invalid group: $g" >&2
      exit 1
      ;;
  esac
done

mkdir -p "$TARGET_SKILLS_DIR"

BACKUP_CREATED=false
ensure_backup_dir() {
  if [[ "$BACKUP_CREATED" == false ]]; then
    mkdir -p "$BACKUP_ROOT"
    BACKUP_CREATED=true
  fi
}

for skill in "${SELECTED_SKILLS[@]}"; do
  src="$SOURCE_SKILLS_DIR/$skill"
  dst="$TARGET_SKILLS_DIR/$skill"
  if [[ ! -d "$src" ]]; then
    echo "[WARN] Skill not found in source: $skill"
    continue
  fi
  if [[ -d "$dst" ]]; then
    ensure_backup_dir
    mkdir -p "$BACKUP_ROOT/skills"
    cp -R "$dst" "$BACKUP_ROOT/skills/$skill"
    rm -rf "$dst"
  fi
  cp -R "$src" "$dst"
  echo "[OK] Installed skill: $skill"
done

if [[ "$INSTALL_GEMINI" == false ]]; then
  read -r -p "Install templates/GEMINI.md to ${TARGET_GEMINI_MD}? (y/N): " answer
  if [[ "$answer" =~ ^[Yy]$ ]]; then
    INSTALL_GEMINI=true
  fi
fi

if [[ "$INSTALL_GEMINI" == true ]]; then
  PROCEED=true
  if [[ -f "$TARGET_GEMINI_MD" && "$FORCE" == false ]]; then
    read -r -p "${TARGET_GEMINI_MD} already exists. Back up and overwrite? (y/N): " overwrite
    if [[ ! "$overwrite" =~ ^[Yy]$ ]]; then
      PROCEED=false
      echo "[SKIP] Kept existing ${TARGET_GEMINI_MD}"
    fi
  fi
  if [[ "$PROCEED" == true ]]; then
    if [[ -f "$TARGET_GEMINI_MD" ]]; then
      ensure_backup_dir
      cp "$TARGET_GEMINI_MD" "$BACKUP_ROOT/GEMINI.md"
    fi
    cp "$SOURCE_GEMINI_MD" "$TARGET_GEMINI_MD"
    echo "[OK] Installed GEMINI.md to ${TARGET_GEMINI_MD}"
  fi
fi

if [[ "$BACKUP_CREATED" == true ]]; then
  echo "[INFO] Backup saved to: $BACKUP_ROOT"
fi
echo "[DONE] Installed ${#SELECTED_SKILLS[@]} skill(s) into $TARGET_SKILLS_DIR"
