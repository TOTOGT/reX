#!/bin/bash
# usage: redo.sh N tag b1 b2 ... : per-b generate (larger N), verify, compact
N=$1; TAG=$2; shift 2; D=/tmp/claude-0/k13
for b in "$@"; do
  raw=$D/rawr-$TAG.txt; rm -f $raw
  /tmp/claude-0/wit17 1034 13 $b $b $N $raw >> $D/genr-$TAG.log 2>&1 || { echo GENFAIL $b >> $D/err-r$TAG.txt; continue; }
  [ -s $raw ] || { echo "b=$b no pairs" >> $D/verr-$TAG.log; continue; }
  out=$(/tmp/claude-0/ver17 1034 13 $raw 2>&1 | tail -n 1); echo "$b $out" >> $D/verr-$TAG.log
  case "$out" in verified*) awk '{print $1,$2}' $raw >> $D/compact-R$TAG.txt;; *) echo "VERFAIL $b $out" >> $D/err-r$TAG.txt;; esac
  rm -f $raw
done
echo DONE >> $D/verr-$TAG.log
