#!/bin/bash
# Install ROS Skills ke semua AI yang terdeteksi di laptop ini.
# Cara pakai: bash install.sh
# Atau: bash install.sh --copy   (copy, bukan symlink)
# Atau: bash install.sh --force  (timpa install lama; bisa digabung: --copy --force)
set -e
MODE="symlink"
FORCE=0
for arg in "$@"; do
  if [ "$arg" = "--copy" ]; then MODE="copy"; fi
  if [ "$arg" = "--force" ]; then FORCE=1; fi
done
SRC="$(cd "$(dirname "$0")/skills" && pwd)"
echo "Sumber skills: $SRC"
install_one() {
  local dest="$1"
  local label="$2"
  mkdir -p "$dest"
  for d in "$SRC"/*/; do
    name=$(basename "$d")
    target="$dest/$name"
    if [ -e "$target" ] || [ -L "$target" ]; then
      if [ "$FORCE" = "1" ]; then
        rm -rf "$target"
      else
        echo "  skip $label/$name (sudah ada, pakai --force untuk menimpa)"
        continue
      fi
    fi
    if [ "$MODE" = "copy" ]; then
      cp -r "$d" "$target"
    else
      ln -s "$d" "$target"
    fi
    echo "  ok $label/$name"
  done
  # Bersihkan skill lama yang sudah digabung di v1.2.0
  old="$dest/research-writing-naturalization"
  if [ -e "$old" ] || [ -L "$old" ]; then
    rm -rf "$old"
    echo "  hapus $label/research-writing-naturalization (sudah gabung ke research-writing)"
  fi
}
# Pilih tujuan: --only claude,codex,gemini,cursor,copilot (dipisah koma,
# boleh "--only claude" atau "--only=claude"), atau --project untuk
# install ke folder project saat ini saja.
ONLY=""
PROJECT=0
prev=""
for arg in "$@"; do
  if [ "$prev" = "--only" ]; then ONLY="$arg"; prev=""; continue; fi
  case "$arg" in
    --only=*) ONLY="${arg#--only=}" ;;
    --only) prev="--only" ;;
    --project) PROJECT=1 ;;
  esac
done
want() {
  [ -z "$ONLY" ] && return 0
  case ",$ONLY," in *,"$1",*) return 0 ;; *) return 1 ;; esac
}
if [ "$PROJECT" = "1" ]; then
  install_one "./.agents/skills" "Project .agents"
  install_one "./.claude/skills" "Project .claude"
  install_one "./.codex/skills" "Project .codex"
else
  # .agents/skills adalah folder bersama yang dibaca Codex, Gemini CLI,
  # Cursor, dan Copilot — jadi tiap AI itu ikut memasang ke sana.
  want claude && install_one "$HOME/.claude/skills" "Claude Code"
  { want codex || want gemini || want cursor || want copilot; } && install_one "$HOME/.agents/skills" "Agents (Codex/Gemini/Cursor/Copilot)"
  want codex && install_one "$HOME/.codex/skills" "Codex (legacy)"
  want gemini && install_one "$HOME/.gemini/skills" "Gemini CLI"
  want cursor && install_one "$HOME/.cursor/skills" "Cursor"
  want copilot && install_one "$HOME/.copilot/skills" "Copilot"
fi
echo ""
echo "Selesai. Restart AI kamu, lalu cek:"
echo "  Claude Code: ketik / lalu lihat daftar skill"
echo "  Codex: ketik \$ lalu lihat daftar skill, atau /skills"
echo "  Gemini CLI: jalankan /skills list, lalu /skills reload kalau perlu"
echo "  Cursor: cek daftar skill di pengaturan"
