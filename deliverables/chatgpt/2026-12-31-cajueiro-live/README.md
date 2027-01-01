# Cajueiro • continuous walking meditation
Adaptation of grossi-ops/cajueiro Web Audio layers for Python and FFmpeg. Randomized filtered ocean and mangrove textures, 111 and 117 Hz tones and a modulated 110 Hz voice. Illustrated scene, bilingual prompts every 45 seconds, QR to the walk. No external recordings. See description.txt for suggested YouTube copy. Verify the destinations and event status before publishing.

Before provisioning a dedicated Ubuntu 24.04 Vultr host, verify credit expiry, compute costs and transfer allowance. At 3 Mbps video + 128 kbps audio budget roughly 1.01 TB per 30 days plus overhead. Actual bitrate varies. Test CPU load and upload stability privately before committing. Deleting a server may be required to end charges. No billing cap is implemented.

On the host in this unpacked directory run
```
sudo apt-get update
sudo apt-get install -y ffmpeg fonts-dejavu-core python3-numpy python3-scipy python3-pil python3-reportlab
/usr/bin/python3 cajueiro.py
sudo install -d /opt/cajueiro
sudo install -m 644 cajueiro.py /opt/cajueiro/
sudo install -m 644 cajueiro.service /etc/systemd/system/
sudo install -d -m 700 /etc/cajueiro
sudo touch /etc/cajueiro/ingest
sudo chmod 600 /etc/cajueiro/ingest
sudo nano /etc/cajueiro/ingest
```
Use a private YouTube Studio encoder stream with auto-start disabled. Enter the full RTMPS server URL followed by / and the stream key on one line in the editor. Keep this file private. FFmpeg arguments expose the key to local process viewers. Use a dedicated host, avoid sharing process logs and rotate if exposed.

```
sudo systemctl daemon-reload
sudo systemctl start cajueiro
sudo systemctl is-active cajueiro
```
Check Studio preview, volume, QR, dropped frames and synchronization over an hour. 720p H.264 at 30 fps from 10 generated frames/s, 2-second keyframes, AAC stereo duplicated mono. Review https://support.google.com/youtube/answer/2853702 before going public. Enable boot restart only when ready with sudo systemctl enable cajueiro. Manage visibility and Go Live separately in Studio. Stop with sudo systemctl disable --now cajueiro and end the stream in Studio. The service retries encoder exits after 30 seconds. It cannot guarantee uptime or reopen an ended broadcast.
