#!/usr/bin/env bash
set -e
BASE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
VENV="$BASE_DIR/.venv"
sudo apt-get update -qq >/dev/null
sudo apt-get install -y -qq python3-venv >/dev/null
python3 -m venv "$VENV"
"$VENV/bin/python" -m pip install -q --disable-pip-version-check --upgrade pip
"$VENV/bin/python" -m pip install -q --disable-pip-version-check numpy pandas scikit-learn matplotlib mlxtend tensorflow-cpu==2.22.0
if ! grep -Fq "$VENV/bin/python" "$HOME/.bashrc"; then
    printf '\npython3() { "%s" "$@"; }\n' "$VENV/bin/python" >> "$HOME/.bashrc"
fi
printf 'DONE\n'
