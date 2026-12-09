#!/usr/bin/env bash
set -euo pipefail

UNITY_VERSION="6000.3.30f1"
UNITY_BIN="${HOME}/.local/bin/unity"

if [ ! -x "$UNITY_BIN" ]; then
  UNITY_BIN="$(command -v unity || true)"
fi
if [ -z "$UNITY_BIN" ] || [ ! -x "$UNITY_BIN" ]; then
  echo "Unity CLI not found. Reopen the terminal or rerun .devcontainer/install-unity-cli.sh"
  exit 1
fi

echo "Checking Unity account session..."
if ! "$UNITY_BIN" auth status --format json; then
  echo
  echo "Sign in first with: unity auth login"
  echo "Complete sign-in yourself in the official Unity page; never paste passwords or codes into chat."
  exit 2
fi

echo
echo "Activating/checking Unity Personal license."
echo "If Unity displays legal terms, the account holder must read and accept them personally."
"$UNITY_BIN" license activate --personal
"$UNITY_BIN" license status

echo
echo "Installing Unity $UNITY_VERSION and the minimal Android toolchain."
echo "This is a large download. Keep the Codespace open until it finishes."
echo "No EULA-acceptance flags are passed automatically."
"$UNITY_BIN" install "$UNITY_VERSION"

"$UNITY_BIN" install-modules --editor-version "$UNITY_VERSION" \
  --module android android-sdk-ndk-tools android-open-jdk \
  --no-child-modules

"$UNITY_BIN" install-modules --editor-version "$UNITY_VERSION" \
  --module android-ndk-r27c cmake-3.22.1 \
  android-sdk-build-tools-36.0.0 \
  android-sdk-platform-tools-37.0.1 \
  android-sdk-platforms-36 \
  android-sdk-command-line-tools-21.0

echo
echo "Checking Editor and Android toolchain..."
EDITOR="$HOME/Unity/Hub/Editor/$UNITY_VERSION/Editor/Unity"
test -x "$EDITOR"
"$EDITOR" -version
ANDROID="$HOME/Unity/Hub/Editor/$UNITY_VERSION/Editor/Data/PlaybackEngines/AndroidPlayer"
test -d "$ANDROID/SDK"
test -d "$ANDROID/NDK"
test -d "$ANDROID/OpenJDK"
"$UNITY_BIN" editors --installed --long
echo "UNITY_ANDROID_SETUP_VERIFIED"
