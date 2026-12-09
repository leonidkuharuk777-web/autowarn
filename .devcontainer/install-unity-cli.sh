#!/usr/bin/env bash
set -euo pipefail

INSTALLER="$(mktemp)"
trap 'rm -f "$INSTALLER"' EXIT

curl -fsSL --connect-timeout 10 --max-time 90 \
  https://public-cdn.cloud.unity3d.com/hub/prod/cli/install.sh \
  -o "$INSTALLER"
bash "$INSTALLER"

if [ -x "$HOME/.local/bin/unity" ]; then
  UNITY_BIN="$HOME/.local/bin/unity"
elif command -v unity >/dev/null 2>&1; then
  UNITY_BIN="$(command -v unity)"
else
  echo "Unity CLI installation finished, but the executable was not found."
  exit 1
fi

mkdir -p "$HOME/.local/bin"
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc" ;;
esac

"$UNITY_BIN" --version
echo
echo "Unity CLI is ready. The Editor is not installed yet."
echo "Next: read docs/UNITY-CODESPACES.md and run the setup steps manually."
