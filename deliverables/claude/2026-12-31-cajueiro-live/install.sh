#!/bin/bash
# Run on an always-on Ubuntu 24.04 server, from the folder holding these files:
#   sudo bash install.sh
set -euo pipefail
cd "$(dirname "$0")"
apt-get update
apt-get install -y ffmpeg fonts-dejavu-core python3-numpy python3-scipy python3-pil python3-reportlab
install -d /opt/cajueiro
install -m 644 cajueiro.py /opt/cajueiro/
install -m 644 cajueiro.service /etc/systemd/system/
install -d -m 700 /etc/cajueiro
read -rsp "YouTube RTMPS server URL (hidden): " server; echo
read -rsp "YouTube stream key (hidden): " key; echo
(umask 077; printf '%s/%s\n' "${server%/}" "$key" > /etc/cajueiro/ingest)
systemctl daemon-reload
systemctl enable cajueiro
systemctl restart cajueiro
sleep 20
systemctl is-active cajueiro
echo "Check the preview in YouTube Studio before you press Go Live."
