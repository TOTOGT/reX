# Deploying the Cajueiro stream

**Gate:** do not deploy to Vultr until ChatGPT has independently verified this version.

1. YouTube: verify the channel and enable live streaming (first activation can take 24 hours).
2. In YouTube Studio create an encoder stream. Keep it Private. Turn auto-start off.
3. Create an Ubuntu 24.04 server. Check credit expiry, compute price and transfer allowance first:
   about 1.01 TB per 30 days at the configured 3 Mbps video + 128 kbps audio, before overhead.
4. Put cajueiro.py, cajueiro.service and install.sh in one folder on it and run `sudo bash install.sh`.
   Type the RTMPS server URL and stream key at the hidden prompts. Never commit or paste them elsewhere.
5. Check preview, audio, QR, dropped frames and CPU in Studio for at least an hour, then press Go Live.

Stop: `sudo systemctl disable --now cajueiro`, then end the stream in Studio. Delete the server to end charges.
The key appears in the ffmpeg process arguments, so use a server only you can log into.

Poster: `python3 cajueiro.py --poster`. Preview: `python3 cajueiro.py`.

Memory: ChatGPT's local run peaked at about 715 MiB for ffmpeg plus 143 MiB for Python. Use at least 2 GB RAM.
