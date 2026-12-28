#!/bin/sh
cd "$(dirname "$0")"
python3 drive.py 21 540 700 > m21.txt 2>&1
python3 drive.py 22 700 880 > m22.txt 2>&1
python3 drive.py 23 900 1100 > m23.txt 2>&1
python3 drive.py 24 1150 1350 > m24.txt 2>&1
