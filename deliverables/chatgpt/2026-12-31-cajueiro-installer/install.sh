#!/bin/bash
# Run sudo bash install.sh beside cajueiro.py and cajueiro.service.
set +x
set -euo pipefail
cd "$(dirname "$0")"
stop_install() { echo "Installation cancelled. $1" >&2; exit 1; }
[[ -f cajueiro.py && -f cajueiro.service ]] || stop_install 'Missing program or unit.'
echo 'Check YouTube Studio first. Select the private event, turn auto-start off and assign a dedicated cajueiro key. Never use the default key.'
IFS= read -r -p 'Type cajueiro to confirm these settings. Enter cancels. ' answer || exit 1
[[ "$answer" == cajueiro ]] || stop_install 'Confirmation required.'
IFS= read -rs -p 'Primary YouTube RTMPS server URL (hidden) ' server || exit 1
echo
[[ "$server" =~ ^rtmps://a[.]rtmps[.]youtube[.]com(:443)?/live2/?$ ]] || stop_install 'Expected the primary YouTube RTMPS /live2 URL.'
IFS= read -rs -p 'Dedicated cajueiro stream key (hidden) ' key || exit 1
echo
[[ "$key" =~ ^[a-zA-Z0-9_-]{8,}$ ]] || stop_install 'Missing or malformed key.'
apt-get update </dev/null
apt-get install -y ffmpeg fonts-dejavu-core python3-numpy python3-scipy python3-pil python3-reportlab </dev/null
install -d /opt/cajueiro
install -m 644 cajueiro.py /opt/cajueiro/
install -m 644 cajueiro.service /etc/systemd/system/
install -d -m 700 /etc/cajueiro
tmp=$(mktemp /etc/cajueiro/.ingest.XXXXXX)
trap 'rm -f -- "$tmp"' EXIT
trap 'exit 1' HUP INT TERM
chmod 600 "$tmp"
printf '%s/%s\n' "${server%/}" "$key" > "$tmp"
unset key server
mv -fT -- "$tmp" /etc/cajueiro/ingest
trap - EXIT HUP INT TERM
systemctl daemon-reload
systemctl enable cajueiro
systemctl restart cajueiro
sleep 20
systemctl is-active cajueiro
echo 'Check private ingest in Studio. Service status alone cannot confirm delivery.'
