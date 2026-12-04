#!/bin/sh
# Installs or updates SUTI-experten for AI coding tools that read Agent Skills
# (Claude Code, Codex, GitHub Copilot, Gemini CLI, Cursor and others).
#
#   curl -fsSL https://raw.githubusercontent.com/SUTI-se/suti-experten/main/install.sh | sh
#
# The script downloads the latest release from GitHub and copies the skill
# folder to ~/.agents/skills/ and, if Claude Code is present, ~/.claude/skills/.
# It replaces an earlier installation of the same skill and touches nothing else.
set -eu

NAME=suti-experten
URL="${SUTI_EXPERTEN_URL:-https://github.com/SUTI-se/suti-experten/releases/latest/download/suti-experten-skill.tar.gz}"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

echo "Downloading SUTI-experten ..."
case "$URL" in
  http://*|https://*) curl -fsSL "$URL" -o "$tmp/skill.tar.gz" ;;
  *) cp "$URL" "$tmp/skill.tar.gz" ;;
esac
tar -xzf "$tmp/skill.tar.gz" -C "$tmp"
if [ ! -f "$tmp/$NAME/SKILL.md" ]; then
  echo "The downloaded archive does not contain $NAME/SKILL.md. Nothing was installed." >&2
  exit 1
fi

install_to() {
  mkdir -p "$1"
  rm -rf "${1:?}/$NAME"
  cp -R "$tmp/$NAME" "$1/$NAME"
  echo "Installed in $1/$NAME"
}

install_to "$HOME/.agents/skills"
if [ -d "$HOME/.claude" ] || command -v claude >/dev/null 2>&1; then
  install_to "$HOME/.claude/skills"
fi

versions=$(ls "$tmp/$NAME/references" | sort -r | tr '\n' ' ')
echo "SUTI versions included: $versions"
echo "Done. Start a new session in your tool and ask a question about SUTI."
