#!/usr/bin/env bash
# One-shot installer for Ubuntu/Debian VPS. Run from the project folder as root: sudo bash setup_vps.sh
set -e
apt-get update && apt-get install -y python3 python3-venv python3-pip
mkdir -p /opt/anubhab
cp -r ./* /opt/anubhab/
cd /opt/anubhab
python3 -m venv venv
./venv/bin/pip install -r requirements.txt
cp anubhab.service /etc/systemd/system/anubhab.service
systemctl daemon-reload
systemctl enable --now anubhab
echo "Done. Status: systemctl status anubhab   Logs: journalctl -u anubhab -f"
