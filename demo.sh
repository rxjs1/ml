#!/usr/bin/env bash
set -e
sudo apt update
sudo apt install -y python3-pip python3-venv
python3 -m pip install --user --upgrade pip
python3 -m pip install --user pandas numpy scikit-learn matplotlib tensorflow mlxtend