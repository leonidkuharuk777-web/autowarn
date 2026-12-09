#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="${CODESPACE_VSCODE_FOLDER:-$PWD}"
cd "$ROOT"

UNITY_BIN="$HOME/.local/bin/unity"
if [ ! -x "$UNITY_BIN" ]; then
  UNITY_BIN="$(command -v unity || true)"
fi
if [ -z "$UNITY_BIN" ] || [ ! -x "$UNITY_BIN" ]; then
  echo "[Unity setup] Unity CLI is not installed yet."
  exit 0
fi

VERSION="6000.3.30f1"
EDITOR="$HOME/Unity/Hub/Editor/$VERSION/Editor/Unity"
MARKER="$HOME/.unity-codespaces-android-ready"

if [ -x "$EDITOR" ] && [ -f "$MARKER" ]; then
  echo "[Unity setup] Unity $VERSION with Android modules is already installed."
  exit 0
fi

echo "[Unity setup] Checking Unity sign-in..."
if ! "$UNITY_BIN" auth status --format json >/dev/null 2>&1; then
  echo
  echo "ACTION REQUIRED ONCE: sign in to Unity in the terminal with:"
  echo "  unity auth login"
  echo "Complete sign-in only on the official Unity website."
  echo "Then reopen the Codespace; installation will start automatically."
  exit 0
fi

echo "[Unity setup] Checking Personal license..."
if ! "$UNITY_BIN" license status >/dev/null 2>&1; then
  echo "ACTION REQUIRED: the Unity account holder must review and activate the Personal license:"
  echo "  unity license activate --personal"
  echo "After the account holder accepts any displayed official terms, reopen the Codespace."
  exit 0
fi

echo "[Unity setup] Installing Unity Editor $VERSION and Android build support."
echo "This may take a long time and use substantial cloud storage."
"$UNITY_BIN" install "$VERSION"
"$UNITY_BIN" install-modules --editor-version "$VERSION" --module android android-sdk-ndk-tools android-open-jdk --no-child-modules

echo "[Unity setup] Verifying Editor and Android support..."
test -x "$EDITOR"
ANDROID="$HOME/Unity/Hub/Editor/$VERSION/Editor/Data/PlaybackEngines/AndroidPlayer"
test -d "$ANDROID"
"$UNITY_BIN" editors --installed --long
"$UNITY_BIN" license status
touch "$MARKER"
echo "[Unity setup] UNITY_ANDROID_SETUP_VERIFIED"
