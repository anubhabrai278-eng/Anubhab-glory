#!/usr/bin/env bash
# Auto-restart runner: keeps ANUBHAB TEAM server alive (VPS / Termux).
cd "$(dirname "$0")"
PY=${PYTHON:-python3}
while true; do
  echo "[$(date)] starting app.py"
  $PY app.py
  echo "[$(date)] app.py stopped (exit $?), restarting in 3s..."
  sleep 3
done
