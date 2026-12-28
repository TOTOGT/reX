#!/bin/bash
# usage: drive.sh BLO BHI N tag ; chunks of 4 fibres: generate, verify, compact to "b t", delete raw
BLO=$1; BHI=$2; N=$3; TAG=$4; D=/tmp/claude-0/k13
for ((b=BLO; b<=BHI; b+=4)); do
  e=$((b+3)); [ $e -gt $BHI ] && e=$BHI
  raw=$D/raw-$TAG.txt; rm -f $raw
  /tmp/claude-0/wit17 1034 13 $b $e $N $raw >> $D/gen-$TAG.log 2>&1 || { echo "GENFAIL $b" >> $D/err-$TAG.txt; exit 1; }
  out=$(/tmp/claude-0/ver17 1034 13 $raw 2>&1 | tail -1)
  echo "$b-$e $out" >> $D/ver-$TAG.log
  case "$out" in verified*) awk '{print $1,$2}' $raw >> $D/compact-$TAG.txt;; *) echo "VERFAIL $b: $out" >> $D/err-$TAG.txt; exit 2;; esac
  rm -f $raw
done
echo DONE >> $D/ver-$TAG.log
