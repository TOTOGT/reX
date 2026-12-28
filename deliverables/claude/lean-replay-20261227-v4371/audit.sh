export PATH=$HOME/.elan/bin:$PATH
M=/tmp/claude-0/ml/mathlib4; cd $M
export LEAN_PATH=$(lake env printenv LEAN_PATH):$M/w2
:
for o in w2/*.olean; do n=$(basename $o .olean); grep -q "AUDIT $n " /tmp/claude-0/scr/audit_part1.txt && continue
  sed "s/MODNAME/$n/g" /tmp/claude-0/scr/audit_template.lean > w2/Audit_$n.lean
  lake env lean w2/Audit_$n.lean 2>&1 | grep -E "AUDIT|^  |error" | head -8 >> /tmp/claude-0/scr/audit_results.txt
  rm -f w2/Audit_$n.lean
done
echo FINISHED >> /tmp/claude-0/scr/audit_results.txt
