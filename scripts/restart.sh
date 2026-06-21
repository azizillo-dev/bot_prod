#!/usr/bin/env bash
set -euo pipefail

APP_DIR="${APP_DIR:-/home/nabiyev/taxibot_prod}"
SCREEN_NAME="${SCREEN_NAME:-taxibot_prod}"

cd "$APP_DIR"

if [ ! -d venv ]; then
  python3 -m venv venv
fi

. venv/bin/activate
python -m pip install -r requirements.txt

mkdir -p data sessions

screen -S "$SCREEN_NAME" -X quit >/dev/null 2>&1 || true
screen -dmS "$SCREEN_NAME" bash -lc "cd '$APP_DIR' && . venv/bin/activate && exec python main.py"

screen -ls | grep "$SCREEN_NAME" || true
