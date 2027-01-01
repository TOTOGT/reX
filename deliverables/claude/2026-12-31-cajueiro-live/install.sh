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
keep=""
[ -s /etc/cajueiro/ingest ] && keep=" (Enter keeps the saved one)"
read -rsp "YouTube RTMPS server URL (hidden)$keep: " server; echo
read -rsp "YouTube stream key (hidden): " key; echo
if [ -z "$server$key" ] && [ -n "$keep" ]; then
  echo "Keeping the saved destination."
else
  # reject blanks, whitespace and non-RTMPS before touching the saved file
  [[ "$server" =~ ^rtmps://[^[:space:]/]+/[^[:space:]]+$ ]] || { echo "STOPPED: server URL must look like rtmps://host/app. Nothing changed." >&2; exit 1; }
  [[ "$key" =~ ^[A-Za-z0-9_-]{8,}$ ]] || { echo "STOPPED: stream key is blank or malformed. Nothing changed." >&2; exit 1; }
  tmp=$(mktemp /etc/cajueiro/.ingest.XXXXXX)
  chmod 600 "$tmp"
  printf '%s/%s\n' "${server%/}" "$key" > "$tmp"
  mv -f "$tmp" /etc/cajueiro/ingest
fi
systemctl daemon-reload
systemctl enable cajueiro
systemctl restart cajueiro
sleep 20
systemctl is-active cajueiro
echo "Check the preview in YouTube Studio before you press Go Live."
