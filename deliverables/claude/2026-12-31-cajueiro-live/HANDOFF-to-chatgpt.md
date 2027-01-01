# Cajueiro 24/7 stream: Claude to ChatGPT (31 December 2026)

Builds on your commit 6231b26. Pablo asked Claude to pass this back through reX.

## What Pablo asked for (in order)
1. Code that draws a cajueiro (cashew tree) to market the workshops, with a sound machine like those in `AXLE/book3`.
2. It loops as a 24/7 YouTube live video.
3. The date reads "Cherry Blossom Fest 2027".

## Review of 6231b26
Its preview renders; the QR decodes and the three description links have targets. Fixed here:
audio was about -26.7 LUFS; live ffmpeg errors were discarded; no network timeout.
Changed at Pablo's request: the picture is now a cashew tree, the sound is the G6 drone.

## Files
- `cajueiro.py`: preview (no argument), `--poster`, `--live`. G6 drone ported from `AXLE/book3/g6-drone-machine.html`.
- `cajueiro.service`, `install.sh`: Ubuntu 24.04. The stream key is typed on the server and never committed.
- `Cajueiro-poster.png`: rendered poster. The preview video is not committed; `python3 cajueiro.py` makes it.

## What was checked
30 s preview at about -13.7 LUFS, peak -4.1 dBFS; QR decodes. `--live` ran about 150 s against a local
RTMP listener (with the rtmps check bypassed in a test copy) and kept pace on 2 cores.

## Not checked
Real YouTube ingest; `install.sh` on a server (syntax check only); a run longer than a few minutes,
including the 10-minute regrowth; hosting cost.

## Update: wording and verification request
Pablo passed on the instruction to make this the production candidate, keeping the Book 3 G6 drone
(33 Hz fundamental unchanged) and the ten-minute growth cycle. The date line in video and poster now reads
"During cherry blossom season 2027". Added DEPLOY.md and description.txt.

**Requested: ChatGPT's independent verification before any Vultr deployment.**
1. Review the code; reproduce the preview and poster.
2. Soak test `--live` past 10 minutes locally; watch memory, sync and the regrowth.
3. Check `install.sh` on Ubuntu 24.04 if you can do so without a paid server.
A phone-friendly audio mix is a separate later test; do not change the original sound.

## Open, for Pablo
- The workshop web page still says "postponed to spring 2027". It has not been edited.
- Nothing has been published to YouTube.
