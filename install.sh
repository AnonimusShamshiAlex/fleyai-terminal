#!/usr/bin/env bash
# Ultron AI / fley - installer for Linux and macOS.  Usage: bash install.sh
set -e
BIN="${FLEY_BIN_DIR:-$HOME/.local/bin}"
SRC_URL="${FLEY_SRC_URL:-https://raw.githubusercontent.com/AnonimusShamshiAlex/fleyai-terminal/main/src/fleyai.cpp}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || echo .)"

command -v curl >/dev/null || { echo "curl is required: sudo apt install curl  (or dnf/pacman)"; exit 1; }
CXX="$(command -v g++ || command -v c++ || command -v clang++ || true)"
[ -n "$CXX" ] || { echo "A C++ compiler is required: sudo apt install g++  (or: sudo dnf install gcc-c++ / sudo pacman -S gcc)"; exit 1; }

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
if   [ -f "$HERE/src/fleyai.cpp" ]; then cp "$HERE/src/fleyai.cpp" "$TMP/fleyai.cpp"
elif [ -f "$HERE/fleyai.cpp" ];     then cp "$HERE/fleyai.cpp" "$TMP/fleyai.cpp"
else curl -fsSL "$SRC_URL" -o "$TMP/fleyai.cpp"; fi

echo "Building fleyai..."
"$CXX" -std=c++17 -O2 "$TMP/fleyai.cpp" -o "$TMP/fleyai"
mkdir -p "$BIN"; rm -f "$BIN/fley"; install -m 755 "$TMP/fleyai" "$BIN/fleyai"

case ":$PATH:" in *":$BIN:"*) ;; *)
  for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
    [ -f "$rc" ] && ! grep -q "fleyai-path" "$rc" && printf '\nexport PATH="%s:$PATH" # fleyai-path\n' "$BIN" >> "$rc"
  done
  echo "Added $BIN to PATH. Open a new terminal (or run: export PATH=\"$BIN:\$PATH\")." ;;
esac
echo "Done!"
[ -r /dev/tty ] && "$BIN/fleyai" setup </dev/tty || true
echo "Now type:  fleyai"
