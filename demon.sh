#!/usr/bin/env bash
# Install only the Python libraries required by the 58 ML practical solutions.
# Run once from the Exam folder: bash demon.sh

set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
VENV_DIR="$SCRIPT_DIR/.venv"
VENV_PY="$VENV_DIR/bin/python3"
BASHRC="$HOME/.bashrc"

printf '\n=== Installing Python libraries for the ML practicals ===\n'
printf 'Exam folder: %s\n' "$SCRIPT_DIR"

if ! command -v python3 >/dev/null 2>&1; then
    echo "ERROR: Python 3 is not installed. Install Python 3, then run this file again." >&2
    exit 1
fi

# These Ubuntu packages provide venv support and the Tk backend used by Matplotlib plots.
sudo apt-get update
sudo apt-get install -y python3-venv python3-tk

# Use a virtual environment so Ubuntu's protected system Python is not modified.
python3 -m venv "$VENV_DIR"

printf '\nInstalling required Python libraries...\n'
"$VENV_PY" -m pip install --upgrade pip setuptools wheel
"$VENV_PY" -m pip install --prefer-binary \
    numpy \
    pandas \
    scikit-learn \
    matplotlib \
    mlxtend \
    tensorflow-cpu==2.22.0

printf '\nChecking that the libraries can be imported...\n'
"$VENV_PY" - <<'PY'
import numpy
import pandas
import sklearn
import matplotlib
import mlxtend
import tensorflow

print("NumPy:", numpy.__version__)
print("Pandas:", pandas.__version__)
print("Scikit-learn:", sklearn.__version__)
print("Matplotlib:", matplotlib.__version__)
print("Mlxtend:", mlxtend.__version__)
print("TensorFlow:", tensorflow.__version__)
print("All required libraries installed successfully.")
PY

# Make `python3 filename.py` use this venv while the user is inside Exam or a subfolder.
# This avoids asking the user to activate the venv manually every time.
if [[ -f "$BASHRC" ]]; then
    sed -i '/^# >>> ML practical python3 helper >>>$/,/^# <<< ML practical python3 helper <<<$/{d;}' "$BASHRC"
fi
{
    printf '\n# >>> ML practical python3 helper >>>\n'
    printf 'python3() {\n'
    printf '  local _ml_exam_dir=%q\n' "$SCRIPT_DIR"
    printf '  local _ml_exam_python=%q\n' "$VENV_PY"
    cat <<'HELPER'
  case "$PWD/" in
    "$_ml_exam_dir/"*)
      "$_ml_exam_python" "$@"
      ;;
    *)
      command python3 "$@"
      ;;
  esac
}
# <<< ML practical python3 helper <<<
HELPER
} >> "$BASHRC"

printf '\n=== DONE ===\n'
printf 'Python libraries are installed. No CSV files or solution files were changed.\n'
printf 'Close and reopen Ubuntu once. Then run, for example:\n'
printf '  cd %q\n' "$SCRIPT_DIR"
printf '  python3 Slip5.py\n'
printf 'Or inside ml-main:\n'
printf '  cd %q/ml-main\n' "$SCRIPT_DIR"
printf '  python3 s5q1.py\n'
