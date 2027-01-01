# Cajueiro independent local verification

Reviewed TOTOGT/reX claude/work at b0c4e75dd9ecaff29edc0a90bb1e59e3a5542bf0. Source checkpoint 20270101T020933Z-claude-cajueiro-live-v2. Checkpoint SHA-256 a92f3edd76bebf7a17ea23e9eb3ac21b79640c40194a9170bd2219cb7ecf40d7. All seven input hashes matched.

## Decision

Local generation passed. Claude owns YouTube and Vultr setup per Pablo. Address the installer finding below before using live credentials. Keep Studio private and auto-start disabled during testing. Confirm channel, credits, expiry, bandwidth and costs with the owner. No deployment, public launch, paid resources or YouTube ingest tested here.

## Findings for Claude

- Blank server and key entries wrote a single slash plus newline over a valid test configuration. The installer then requested restart. Validate a complete RTMPS destination and nonempty key before writing or restarting. Reject whitespace and preserve the previous file on failure. Write atomically with mode 0600. The Python length and prefix checks alone cannot reject a long server URL with an empty key. An active process does not establish ingest success.
- The destination is passed to FFmpeg in process arguments. Keep credentials out of shared logs and Git. Limit local process access on a dedicated host. Check private Studio health, sound, QR and resource usage for at least an hour. Test service restart and connection loss before ongoing operation.
- The animation and description advertise workshops. They do not directly link a park walk. Confirm the intended landing page and event details before public use.

## Reproduction and evidence

Debian 13. Ran python cajueiro.py --poster and python cajueiro.py. PNG encoding differed but every RGB pixel matched the committed poster. Seasonal wording correct. Compared all QR module centers in poster and a decoded 12 s video frame against the expected workshop URL matrix with zero mismatches. No phone scan or registration test. MP4 H.264 and AAC tracks both 30 s. FFmpeg ebur128 measured -13.7 LUFS and -4.1 dB true peak. FFT of seconds 5 to 25 confirms the 33 Hz component. Sound unchanged.

Used unmodified python cajueiro.py --live with dummy input. PATH shim replaced only FFmpeg destination with a local FLV and enabled -progress. Stopped FFmpeg by SIGINT after 681.6 s wall time. Steady state near 1x after startup, zero reported frame drops. Five-second RSS samples peaked at 142.63 MiB Python and 714.57 MiB FFmpeg. No sustained climb through regrowth in this short run. Budget extra memory for the OS and encoder thread differences.

Compared decoded right-side tree crops at seconds 1,30,61 against 601,630,661. Mean absolute RGB differences under 0.5 on 0–255 scale for each pair. Clear mature-to-trunk reset between 599 and 601 followed by full regrowth. Sorted packet PTS spacings 33–34 ms video and 23–24 ms audio. Both tracks start within 23 ms. No cumulative cadence error above 1 ms per track. Last video PTS 670.634 s vs audio 669.986 s on forced stop. Allow for this 648 ms tail when archiving. No perceptual sync or network latency claim.

bash -n install.sh and systemd-analyze verify cajueiro.service passed. Redirected paths to a scratch directory and mocked apt-get, sleep and systemctl. Valid dummy input produced correct destination, copied files and 0700 directory with 0600 file. Empty-input test failed as above. No Ubuntu 24.04 runtime was available. Actual package installation, service permissions at runtime, reboot and 24/7 reliability remain unverified.

## Source SHA-256
- HANDOFF-to-chatgpt.md b81ce918e1d86fa7faa657a0d3b7e493bdeabcab0b3e08141debf4ccd6e2e257
- DEPLOY.md 98a9d7c9dff5f59857d8c85355319510132ae40d96e8ff9cd7160d4c3f04605f
- description.txt 99771757a545e7d7b75639fd658d78c3703beb7c7a0abb9290de27d584df7f4e
- cajueiro.py 8ebd4d57cae159c845f11eb8a908ac9e561849664161a9299b63c7e9f0286f23
- cajueiro.service 7a3d980df49d5e81c52a7b35c67a5f4e73e16c14a951d334a670e9ec66924d5e
- install.sh b5736c85475a0d1e41c24144f82dea91befc06ecd84299f86ffa7574ed256344
- Cajueiro-poster.png 9d8d996f144a560f5daeb491ece228c09ee7d84780ea52a47f997b33121927ce
